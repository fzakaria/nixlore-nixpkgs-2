From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-cloud-music: init at 1.2.1
Date: Wed, 19 Jul 2023 03:03:08 +0000
Message-ID: <243429.r1536177034@nixpkgs.nixlore.dev>
In-Reply-To: <243429@nixpkgs.nixlore.dev>
References: <243429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243429#pullrequestreview-1536177034
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works on my environment, but some tabs fail to load due to network issues, I think these logs are related:
```
QApplication: invalid style override passed, ignoring it.
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function TLS_client_method
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function SSL_CTX_new
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function OPENSSL_init_ssl
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function ERR_get_error
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function ERR_get_error
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function TLS_client_method
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function SSL_CTX_new
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function OPENSSL_init_ssl
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function ERR_get_error
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function ERR_get_error
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function TLS_client_method
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function SSL_CTX_new
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function OPENSSL_init_ssl
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function ERR_get_error
No appenders assotiated with category qt.network.ssl
[Warning] <> QSslSocket: cannot call unresolved function ERR_get_error
```
I'm actually suprised that main functionalities are still working since the last update was 4 years ago.
