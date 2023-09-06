From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Wed, 06 Sep 2023 22:40:18 +0000
Message-ID: <253561.c1709219438@nixpkgs.nixlore.dev>
In-Reply-To: <253561@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#issuecomment-1709219438
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/253561/commits/230ac4c6384434fa8f04b0ee77df73dfba47b12a I let the cmake hook do all the heavy lifting instead of doing it myself in a `buildPhase` your diff works well but it seems that it breaks the manual removal of some of the outputs and normalization I'd been performing. 

I was hesitant to override the `fixupPhase` for it but tried using `postFixup` instead to no avail.
