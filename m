From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable RANDOM_TRUST_CPU
Date: Mon, 08 Mar 2021 09:15:24 +0000
Message-ID: <114208.c792606646@nixpkgs.nixlore.dev>
In-Reply-To: <114208@nixpkgs.nixlore.dev>
References: <114208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114208#issuecomment-792606646
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM at the first glance, but may I wonder why was I pinged for review?

Github thought it was a good idea to select you for review, so I went with the flow.

> If this is good enough for Debian and Fedora, this will be good enough for us too. Those who don't trust their CPUs (a valid concern if you're a high-profile target) can disable it anyway, right?

Yes, the kernel configuration can be overridden by the kernel command line `random.trust_cpu=off`, see the [linux kernel admin guide](https://www.kernel.org/doc/html/latest/admin-guide/kernel-parameters.html?highlight=random%20trust_cpu).
