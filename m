From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: Add missing runtime dependencies
Date: Wed, 30 Nov 2022 21:31:31 +0000
Message-ID: <203118.r1200040028@nixpkgs.nixlore.dev>
In-Reply-To: <203118@nixpkgs.nixlore.dev>
References: <203118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203118#pullrequestreview-1200040028
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
...ew/pr-203118]$ ./results/checkSSLCert/bin/check_ssl_cert -H https://nixos.org
SSL_CERT OK - nixos.org:443, https, x509 certificate '*.nixos.org' (nixos.org) from 'Let's Encrypt' valid until Feb 20 07:21:08 2023 GMT (expires in 81 days)|days_chain_elem1=81;20;15;; days_chain_elem2=1019;20;15;; days_chain_elem3=669;20;15;;
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
