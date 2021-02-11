From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Feb 2021 20:41:51 +0000
Message-ID: <112477.c777775465@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-777775465
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if we are changing the meaning of `buildMix`, like @cw789 said, shouldn't we be using mix releases? I think they weren't actually part of Mix when `buildMix` was created, so it might make more sense now.

Also, I have a question that is maybe out of scope for this PR, but might be nice to keep in mind. It seems to me that configuration of Mix projects are given at build time. Does that mean that for future NixOS services of Mix applications, rebuilding your system will mean you will have to rebuild every configured Mix applications? Is there a way around it?
