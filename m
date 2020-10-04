From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminology fails to start on Wayland: Xlib: extension "DPMS" missing on display ":0"
Date: Sun, 04 Oct 2020 13:54:20 +0000
Message-ID: <98659.c703259269@nixpkgs.nixlore.dev>
In-Reply-To: <98659@nixpkgs.nixlore.dev>
References: <98659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98659#issuecomment-703259269
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR https://github.com/NixOS/nixpkgs/pull/99556 fixes this issue.

Tested terminology with sway. The `DISPLAY` environment variable should not be set. In my test it was not needed to set `ELM_WAYLAND`.
![Screenshot from 2020-10-04 10-38-26](https://user-images.githubusercontent.com/1217934/95017485-f1822580-062f-11eb-95c6-200e07f0c5b9.png)
