From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (Organisation) Separate/clean the pkgs/application/radio section
Date: Tue, 14 Sep 2021 21:28:59 +0000
Message-ID: <137905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137905
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [radio-section](https://github.com/NixOS/nixpkgs/tree/nixos-21.05/pkgs/applications/radio) contains both radio communication software (for signal processing / software radio, e.g [GNU radio](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/applications/radio/gnuradio/default.nix) [website](https://www.gnuradio.org/about/)) and internet music radio-players (e.g. [pyradio)](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/applications/radio/pyradio/default.nix).

These belong to separate domains (hobbyist vs. end-user) and should therefore be separated. I believe it would make sense to put all the music radio players into the *audio* folder, as it already contains a few radio-players (e.g. [shortwave](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/applications/audio/shortwave/default.nix), which --confusingly-- is also the name of a commonly used radio communication frequency)


----

I would be willing to sift through the section and find all misplaced packages, but I don't know how to work with github and create pull requests.. :innocent:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137905
