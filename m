From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pure Data crashes when attempting to connect to Jack via Pipewire
Date: Thu, 08 Apr 2021 22:23:18 +0000
Message-ID: <118835.c816271322@nixpkgs.nixlore.dev>
In-Reply-To: <118835@nixpkgs.nixlore.dev>
References: <118835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118835#issuecomment-816271322
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine on 0.3.25 straight out of the box in `nix-shell -p puredata --run pd`. Tried enabling jack with 44.1kHz and 48kHz samplerates and confirmed that the sine wave and noise play correctly in the audio/midi test window.
