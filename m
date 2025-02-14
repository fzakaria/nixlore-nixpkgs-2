From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Penpot
Date: Fri, 14 Feb 2025 10:06:58 +0000
Message-ID: <232266.c2658833444@nixpkgs.nixlore.dev>
In-Reply-To: <232266@nixpkgs.nixlore.dev>
References: <232266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232266#issuecomment-2658833444
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Pull Request [#377064](https://github.com/NixOS/nixpkgs/pull/377064) packages the Electron-based client to use with a Penpot instance.

My intention with creating this issue was to have the back-end packaged in NixOS instead of using a Docker-compose file.
It was not clear when I created this issue that the two are usually shipped separately.

The [architecture of Penpot](https://help.penpot.app/technical-guide/developer/architecture/) is the following:

![Image](https://github.com/user-attachments/assets/26d4d894-4944-43d1-94fd-f6cf6a52f6aa)

@teto should I create another issue for the backend or should a maintainer reopen this one ?
