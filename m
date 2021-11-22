From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable kTLS
Date: Mon, 22 Nov 2021 14:58:25 +0000
Message-ID: <146983.c975612845@nixpkgs.nixlore.dev>
In-Reply-To: <146983@nixpkgs.nixlore.dev>
References: <146983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146983#issuecomment-975612845
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking nginxMainline with enable-ktls:
```
sudo grep BIO /var/log/nginx/error.log
2021/11/22 17:47:44 [debug] 9357#9357: *2 BIO_get_ktls_send(): 1
2021/11/22 17:48:44 [debug] 9357#9357: *16 BIO_get_ktls_send(): 1
```

Now need to somehow build openssl 3.0.0 with kTLS support :)
