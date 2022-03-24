From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Thu, 24 Mar 2022 20:39:13 +0000
Message-ID: <158781.c1078233865@nixpkgs.nixlore.dev>
In-Reply-To: <158781@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#issuecomment-1078233865
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken the first "use case", #119942 in a different direction. It was already a separate implementation of the concept, but it now also uses a different name for the function output.
I believe overlay+function args is a useful combination together.
Closing to focus on other things. If anyone finds this idea or pr useful, feel free to make it your own.
Final thought: maybe `result` was a better name than `public`, emphasizing "function-ness" rather than encapsulation.
:v:
