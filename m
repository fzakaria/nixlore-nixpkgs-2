From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: 11.0.8+10 -> 11.0.8-ga
Date: Tue, 25 Aug 2020 14:40:04 +0000
Message-ID: <95123.c680066694@nixpkgs.nixlore.dev>
In-Reply-To: <95123@nixpkgs.nixlore.dev>
References: <95123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95123#issuecomment-680066694
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I changed it from "-ga" to "+10" since thats the versioning the jdk is normally versioned.
Even when you run `java -version` you won't get ga, you'll get the build number.

If there's a workaround for having the build number instead of "ga" I'd prefer that.

I don't know what's the exact problem with the derivation.

/CC @edwtjo
