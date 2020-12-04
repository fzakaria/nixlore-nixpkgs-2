From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Install default KDE apps for music, images and documents
Date: Fri, 04 Dec 2020 01:52:09 +0000
Message-ID: <101725.c738502727@nixpkgs.nixlore.dev>
In-Reply-To: <101725@nixpkgs.nixlore.dev>
References: <101725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101725#issuecomment-738502727
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  This has been my personal choice for a intuitive interface to duplicate through the DE modules, and also having an option (if possible) to switch on and off default apps entirely 

This PR seems pretty simple. Let's add a `minimal` flag to turn off the new applications, and leave the more complex solution for another time, when we have more optional applications.
