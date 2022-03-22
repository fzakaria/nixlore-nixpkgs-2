From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Tue, 22 Mar 2022 16:48:02 +0000
Message-ID: <152113.c1075384123@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1075384123
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes me think you've passed resolve through to ALSA, which is not capable of multiplexing

How would I do otherwise? And what makes Resolve special when other applications work as expected?

I'd imagined that Pipewire is doing all of the plumbing and applications are using various APIs including ALSA as a client interface to Pipewire. If there is a link that I can read to understand modern audio on Linux I would love a reference :)

(Amazing: I've been using Linux for over 20 years, and I've written an Intel HD audio driver from scratch once upon a time, but I'm _completely_ baffled about what's going on with sound on my Linux machines these days!)
