From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Sat, 17 Dec 2022 18:29:55 +0000
Message-ID: <172820.c1356373707@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1356373707
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr that's exactly what i'm trying to do !
i want to add the WCN6855 firmware for the qualcom wifi card of my razer blade 14 (2022)
here is the repo : https://github.com/kvalo/ath11k-firmware
it is trivial to do on arch, however it doesn't work when it is compressed as a .xz and i'd like to be able to add it on nix, not compressing all firmware just for that one file is kind of sad though.
