From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Wed, 09 Mar 2022 16:13:33 +0000
Message-ID: <163075.c1063096833@nixpkgs.nixlore.dev>
In-Reply-To: <163075@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#issuecomment-1063096833
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac I'm actually wondering whether it should: to the best of my understanding currently gnome by default enables both pulseaudio and an incomplete pipewire, which is basically guaranteed to cause trouble somewhere. So I'm considering this as a bugfix currently, though it's only a weak opinion.

Do you have strong opinions on whether this should be in the release notes? :)
