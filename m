From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferdi: 5.6.0 -> 5.6.2
Date: Sat, 18 Sep 2021 14:14:24 +0000
Message-ID: <138304.c922282422@nixpkgs.nixlore.dev>
In-Reply-To: <138304@nixpkgs.nixlore.dev>
References: <138304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138304#issuecomment-922282422
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found the issue, its related to electron: getferdi/sponsors-only#994, and disabling systray works for me
