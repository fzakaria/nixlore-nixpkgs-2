From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trinity Desktop Environment
Date: Tue, 12 Jan 2021 20:57:32 +0000
Message-ID: <108967.c758979040@nixpkgs.nixlore.dev>
In-Reply-To: <108967@nixpkgs.nixlore.dev>
References: <108967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108967#issuecomment-758979040
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not matter if it is “lighter”, the main issue are integration costs. GTK-based DEs are easy to integrate because GNOME platforms is, for better or worse, based on C and simple build systems that do not make many assumptions about the system.

Qt, on the other hand, is notably hard to integrate because it relies heavily on dynamically loaded modules that do not have stable ABI. If Trinity is anything like Qt5 based applications and Plasma, it will require heavy patches and I doubt anyone will find time to package it unless they really want to use it or someone pays them to do it.
