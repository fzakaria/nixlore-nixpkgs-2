From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode Segmentation fault after update
Date: Wed, 09 Sep 2020 19:10:46 +0000
Message-ID: <97443.c689760077@nixpkgs.nixlore.dev>
In-Reply-To: <97443@nixpkgs.nixlore.dev>
References: <97443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97443#issuecomment-689760077
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT your system is on 20.03, and you want to run vscode from unstable?  I am afraid this bug might be related to the breaking fontconfig changes in master.

#94073 cc @jtojnar
