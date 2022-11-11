From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 28.0.3 -> 28.1.2, plugins fixes
Date: Fri, 11 Nov 2022 11:55:05 +0000
Message-ID: <200639.c1311605317@nixpkgs.nixlore.dev>
In-Reply-To: <200639@nixpkgs.nixlore.dev>
References: <200639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200639#issuecomment-1311605317
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm planning to send an upstream PR with [Provide-runtime-plugin-destination-as-relative-path.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/obs-studio/Provide-runtime-plugin-destination-as-relative-path.patch) once it's had a few days on master, since it's fixing general-case breakage for anyone building with a custom install prefix.
