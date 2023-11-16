From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildNixShellImage static PATH is too restrictive
Date: Thu, 16 Nov 2023 21:07:22 +0000
Message-ID: <211454.c1815316460@nixpkgs.nixlore.dev>
In-Reply-To: <211454@nixpkgs.nixlore.dev>
References: <211454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211454#issuecomment-1815316460
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A related issue to this is that there is no way to enter a the nix-shell environment except through the default Docker Image Cmd. I have an experimental patch that I will soon publish that moves the rcfile into `/etc/profile` so that environment can be entered by running `sh --login`.
