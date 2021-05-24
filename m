From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.1.0 -> 3.3.0
Date: Mon, 24 May 2021 15:36:22 +0000
Message-ID: <123900.c847128617@nixpkgs.nixlore.dev>
In-Reply-To: <123900@nixpkgs.nixlore.dev>
References: <123900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123900#issuecomment-847128617
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I get with --verbose:
```
curl --verbose -L "https://get.pulumi.com/releases/sdk/pulumi-v3.3.0-linux-x64.tar.gz?a=4" --output pulumi-v3.3.0-linux-x64.tar.gz
< -L "https://get.pulumi.com/releases/sdk/pulumi-v3.3.0-linux-x64.tar.gz?a=4" --output pulumi-v3.3.0-linux-x64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0*   Trying 99.84.219.107:443...
* Connected to get.pulumi.com (99.84.219.107) port 443 (#0)
* ALPN, offering h2
* ALPN, offering http/1.1
} [5 bytes data]
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
} [512 bytes data]
* TLSv1.3 (IN), TLS handshake, Server hello (2):
{ [122 bytes data]
* TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
{ [19 bytes data]
* TLSv1.3 (IN), TLS handshake, Certificate (11):
{ [4826 bytes data]
* TLSv1.3 (IN), TLS handshake, CERT verify (15):
{ [264 bytes data]
* TLSv1.3 (IN), TLS handshake, Finished (20):
{ [36 bytes data]
* TLSv1.3 (OUT), TLS change cipher, Change cipher spec (1):
} [1 bytes data]
* TLSv1.3 (OUT), TLS handshake, Finished (20):
} [36 bytes data]
* SSL connection using TLSv1.3 / TLS_AES_128_GCM_SHA256
* ALPN, server accepted to use h2
* Server certificate:
*  subject: CN=pulumi.com
*  start date: Feb  8 00:00:00 2021 GMT
*  expire date: Mar  9 23:59:59 2022 GMT
*  subjectAltName: host "get.pulumi.com" matched cert's "*.pulumi.com"
*  issuer: C=US; O=Amazon; OU=Server CA 1B; CN=Amazon
*  SSL certificate verify ok.
* Using HTTP2, server supports multi-use
* Connection state changed (HTTP/2 confirmed)
* Copying HTTP/2 data in stream buffer to connection buffer after upgrade: len=0
} [5 bytes data]
* Using Stream ID: 1 (easy handle 0x7fba1f013000)
} [5 bytes data]
> GET /releases/sdk/pulumi-v3.3.0-linux-x64.tar.gz?a=4 HTTP/2
> Host: get.pulumi.com
> user-agent: curl/7.74.0
> accept: */*
> 
{ [5 bytes data]
* Connection state changed (MAX_CONCURRENT_STREAMS == 128)!
} [5 bytes data]
< HTTP/2 200 
< content-type: application/x-gzip
< content-length: 62778211
< date: Thu, 20 May 2021 20:06:12 GMT
< last-modified: Thu, 20 May 2021 20:01:36 GMT
< etag: "3f38342f45a1560837307df0b96511bf-12"
< content-disposition: attachment; filename=pulumi-v3.3.0-linux-x64.tar.gz
< accept-ranges: bytes
< server: AmazonS3
< x-cache: Hit from cloudfront
< via: 1.1 a4d8112508e8450a57296bb3736a5137.cloudfront.net (CloudFront)
< x-amz-cf-pop: IAD79-C1
< x-amz-cf-id: D3NUhxnpj4TqI4ZfF2fz7_PUcAFkvbAcF94JBoxv0g7ueIj1vX8uIw==
< age: 329235
< 
{ [15991 bytes data]
100 59.8M  100 59.8M    0     0  34.1M      0  0:00:01  0:00:01 --:--:-- 34.1M
* Connection #0 to host get.pulumi.com left intact
```
