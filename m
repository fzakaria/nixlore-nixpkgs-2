From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Wed, 14 Oct 2020 17:06:27 +0000
Message-ID: <96763.c708536490@nixpkgs.nixlore.dev>
In-Reply-To: <96763@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#issuecomment-708536490
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, do you have any objection? 

I'd like for nss to use the system trust store in `/etc/ssl/certs`. That way is possibile to take control of the validation in chromium, firefox and basically all other browsers by setting `security.pki` in NixOS. I can't think of any unwanted side effects of this change.
