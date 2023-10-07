From: "haenoe" <haenoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add labels option
Date: Sat, 07 Oct 2023 12:16:53 +0000
Message-ID: <259240.c1751697145@nixpkgs.nixlore.dev>
In-Reply-To: <259240@nixpkgs.nixlore.dev>
References: <259240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259240#issuecomment-1751697145
X-GitHub-Login: haenoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. Thanks for your answer!

Yeah, I did read the description for `volumes` and it seems I just shamelessly copied the implementation to be on the safe side without thinking ^^'

But you're absolutely right – in this context not using an attrset makes no sense (at least to me now :DD).
That way you can avoid always having to specify the full "config path" and therefore mitigate a lot of repetition. 

I will change the implementation later today and then update the PR!

Thank you so much for your help and for guiding me along the path.
