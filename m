From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Fri, 01 Jul 2022 16:00:22 +0000
Message-ID: <176140.c1172489029@nixpkgs.nixlore.dev>
In-Reply-To: <176140@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#issuecomment-1172489029
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I'm ~fine with this, I think I preferred the requireFile solution from the earlier solution though. It's a little difficult since I believe since hydra is going to cache the data.zip it will "redistribute" it even when building the unfree version. Its just being distributed _without_ any of the other binaries at all. Even though I think the allowed distribution is only when distributing it with make and play.

If both are marked as not being redistributable I think the problem goes away

 but lets give the people involved in the last PR a chance to have some input

@anna328p @leo60228
