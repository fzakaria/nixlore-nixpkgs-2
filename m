From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.1.0 -> 3.3.0
Date: Mon, 24 May 2021 15:45:27 +0000
Message-ID: <123900.c847137715@nixpkgs.nixlore.dev>
In-Reply-To: <123900@nixpkgs.nixlore.dev>
References: <123900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123900#issuecomment-847137715
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, seems I'm getting a different binary:
```
< HTTP/1.1 200 OK
< Content-Type: application/x-gzip
< Content-Length: 62778192
< Connection: keep-alive
< Date: Thu, 20 May 2021 19:13:04 GMT
< Last-Modified: Thu, 20 May 2021 13:42:44 GMT
< ETag: "37edd7f9c74e1cdae5e9c093406f9fb5-12"
< Content-Disposition: attachment; filename=pulumi-v3.3.0-linux-x64.tar.gz
< Accept-Ranges: bytes
* Server AmazonS3 is not blacklisted
< Server: AmazonS3
< X-Cache: Hit from cloudfront
< Via: 1.1 0883b90b3f1903ffbd69ae1c8936b7a6.cloudfront.net (CloudFront)
```
I also tried downloading this on some EC2 instance in eu-west-1 and I'm getting the same binary as in my local machines.

SSL looks good BTW.

> to bypass any URL-based caching, though I'd be really surprised if that gives a different answer

Didn't make any difference
