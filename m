From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/writeTextFile: fix for names with spaces
Date: Mon, 07 Mar 2022 14:25:00 +0000
Message-ID: <162246.c1060743025@nixpkgs.nixlore.dev>
In-Reply-To: <162246@nixpkgs.nixlore.dev>
References: <162246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162246#issuecomment-1060743025
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will happen because the value of `target` doesn't contain the escapes, it contains the actual file name. The escapes are processed at parse time.
