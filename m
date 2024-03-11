From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Mon, 11 Mar 2024 18:57:48 +0000
Message-ID: <130882.c1989214144@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-1989214144
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @workflow did you finally solved your microphone issue? I have exactly the same issue (but what do you mean by analogue vs built-in microphone?). I asked some questions in https://discourse.nixos.org/t/dell-xps-13-9320-microphone-not-working/40932

@tobiasBora Hey, it has been working now for a while yes, though I can't remember exactly what fixed it!
I'm still using the following kernel patches: https://github.com/workflow/dotfiles/blob/fe458ebe54c659baadc9ee0a503edd4b971864a1/machines/flexbox/system.nix#L22

Here's what I meant:

Internal: Built-in Microphone (working now :heavy_check_mark: )
Analogue: External mic connected via AUX out (audio jack) (:grey_question: not sure since I switched to using a USB-C adapter, then it works)
