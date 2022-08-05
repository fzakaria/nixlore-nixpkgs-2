From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 2.0.0 -> 2.0.6
Date: Fri, 05 Aug 2022 22:19:25 +0000
Message-ID: <182917.c1207025121@nixpkgs.nixlore.dev>
In-Reply-To: <182917@nixpkgs.nixlore.dev>
References: <182917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182917#issuecomment-1207025121
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I should have ran nix-review. Is tensorflow a reasonable test depend for flatbuffers to ease catching it via ofborg next time? Or is it too heavyweight?

Tensorflow is fairly heavyweight, but I'm not sure what the ofborg build limits are exactly... IIRC tensorflow should be ~6hrs on a 4 vCPU machine
