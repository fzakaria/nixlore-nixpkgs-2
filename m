From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio can't run emulators
Date: Tue, 14 Mar 2023 13:40:50 +0000
Message-ID: <214817.c1468125306@nixpkgs.nixlore.dev>
In-Reply-To: <214817@nixpkgs.nixlore.dev>
References: <214817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214817#issuecomment-1468125306
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy i cannot disable libvirt, and android studio doesn't work because of that issue.

edit: i could fix it with `  systemd.enableUnifiedCgroupHierarchy = lib.mkForce true;`
