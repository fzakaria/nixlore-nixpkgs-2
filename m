From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 23.05 builds but won't boot
Date: Thu, 10 Aug 2023 12:36:41 +0000
Message-ID: <248293.c1673137614@nixpkgs.nixlore.dev>
In-Reply-To: <248293@nixpkgs.nixlore.dev>
References: <248293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248293#issuecomment-1673137614
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wriver4 We're going to need to know which unit actually failed. I believe `systemctl list-units --failed` should list anything that failed and lead to emergency mode. If not, we'll need to see more logs.
