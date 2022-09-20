From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Tue, 20 Sep 2022 21:39:47 +0000
Message-ID: <191729.c1252943645@nixpkgs.nixlore.dev>
In-Reply-To: <191729@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#issuecomment-1252943645
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only package that uses wxgtk-gtk2 that I found is audacity-gtk2, but audacity-gtk3 works too. If there isn't any problem, I think it's better to remove audacity-gtk2 and remove wxgtk-gtk2.

Agreed, we should try to move away from any gtk2-based packages. Because of that I think not including gtk2 support in this newer version is preferable.
