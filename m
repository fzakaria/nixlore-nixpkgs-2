From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 17 Mar 2023 15:15:52 +0000
Message-ID: <221604.c1473997415@nixpkgs.nixlore.dev>
In-Reply-To: <221604@nixpkgs.nixlore.dev>
References: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1473997415
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked all the /nix/store/*.defaults above.  All with /etc/etc contain my version from configuration.nix.  All system-path - stock file. The xdg-user-dirs-0.18 also contains stock file. Here is how stock file looks:
```
# Default settings for user directories
#
# The values are relative pathnames from the home directory and
# will be translated on a per-path-element basis into the users locale
DESKTOP=Desktop
DOWNLOAD=Downloads
TEMPLATES=Templates
PUBLICSHARE=Public
DOCUMENTS=Documents
MUSIC=Music
PICTURES=Pictures
VIDEOS=Videos
# Another alternative is:
#MUSIC=Documents/Music
#PICTURES=Documents/Pictures
#VIDEOS=Documents/Videos
```
