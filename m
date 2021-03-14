From: "stigok" <stigok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Sun, 14 Mar 2021 22:51:14 +0000
Message-ID: <101445.c798994876@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-798994876
X-GitHub-Login: stigok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had this issue today on unstable. To get it working again I did the following
```
# tar -cf ~/acme-backup.tar /var/lib/acme
# rm -rf /var/lib/acme
# mkdir /var/lib/acme
# chown acme /var/lib/acme
```
Lots of good hints in this thread here. Thanks!
