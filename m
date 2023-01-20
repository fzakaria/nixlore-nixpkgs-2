From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extender available on self-references
Date: Fri, 20 Jan 2023 02:22:53 +0000
Message-ID: <210976.c1397847850@nixpkgs.nixlore.dev>
In-Reply-To: <210976@nixpkgs.nixlore.dev>
References: <210976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210976#issuecomment-1397847850
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, @ncfavier was expressing concern about this change if it really increases evaluation time by that much. However, he re-ran the evaluator and it came back with +0.15% CPU time. I'm guessing that these timings are somewhat noisy because we are running in a very cloudy environment.
