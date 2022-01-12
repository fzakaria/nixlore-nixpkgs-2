From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s2n-tls: 1.3.0 -> 1.3.4
Date: Wed, 12 Jan 2022 18:19:49 +0000
Message-ID: <151273.r850845430@nixpkgs.nixlore.dev>
In-Reply-To: <151273@nixpkgs.nixlore.dev>
References: <151273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151273#pullrequestreview-850845430
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can build every derivations directly depending on `s2n-tls` :
```session
$ nixpkgs-review pr 151273 -p s2n-tls -p aws-c-auth -p aws-c-event-stream -p aws-c-http -p aws-c-io -p aws-c-mqtt -p aws-c-s3 -p aws-crt-cpp -p aws-sdk-cpp
```
Result of `nixpkgs-review pr 151273` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- aws-c-auth
- aws-c-event-stream
- aws-c-http
- aws-c-io
- aws-c-mqtt
- aws-c-s3
- aws-crt-cpp
- aws-sdk-cpp
- s2n-tls

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
