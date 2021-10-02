From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk 17
Date: Sat, 02 Oct 2021 09:47:38 +0000
Message-ID: <137956.c932724058@nixpkgs.nixlore.dev>
In-Reply-To: <137956@nixpkgs.nixlore.dev>
References: <137956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137956#issuecomment-932724058
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I'm not sure if older jdks in nixpkgs run tests either. E.g. this [openjdk16 build](https://hydra.nixos.org/log/8w4mq3cywn4gbv7qapdfw5agh7krdl6c-openjdk-16+36.drv) looks like it builds the tests but doesn't run them - there's no "X tests passed" or anything like that in the logs.

Same for javadoc - older jdks dont include them as well - they build them but don't copy to $out
