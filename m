From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: don't depend on p7zip for build
Date: Sun, 14 Nov 2021 19:04:11 +0000
Message-ID: <145960.c968346094@nixpkgs.nixlore.dev>
In-Reply-To: <145960@nixpkgs.nixlore.dev>
References: <145960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145960#issuecomment-968346094
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I assumed the date from `7z --version` was when it was last updated. The huge build closure is also a bit surprising.

I agree, it would be best to keep using `p7zip` for builds in this case.
