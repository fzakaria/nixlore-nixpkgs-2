From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 94.0.4606.50 -> 97.0.4692.56
Date: Tue, 04 Jan 2022 05:35:30 +0000
Message-ID: <153247.c1004540723@nixpkgs.nixlore.dev>
In-Reply-To: <153247@nixpkgs.nixlore.dev>
References: <153247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153247#issuecomment-1004540723
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a specific combination of media playback that reliably reproduces the crash to verify that the update does solve it? Vivaldi seems to automatically update ffmpeg, storing a compatible version in the user's home directory.

Furthermore, I'm rather concerned about the switch to arch pkgs, do they keep old versions around? It is worrying if this derivation breaks frequently. Ubuntu seems to favour snap and perhaps it is better if it is extracted from the snap instead? Given that it is the alternative source that vivaldi uses in their ffmpeg update script.
