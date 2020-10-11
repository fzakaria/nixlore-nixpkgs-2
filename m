From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis service: Listen on localhost by default
Date: Sun, 11 Oct 2020 02:09:44 +0000
Message-ID: <100195.r506137796@nixpkgs.nixlore.dev>
In-Reply-To: <100195@nixpkgs.nixlore.dev>
References: <100195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100195#pullrequestreview-506137796
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with this change in general, I'm not sure about the expectations of the release notes text. Should it mention a way to revert to the previous behaviour? Is this something we want to get into 20.09 if possible? Redis does by default listen on localhost on all other distros, so this honestly is unexpected behaviour. CC @jonringer
