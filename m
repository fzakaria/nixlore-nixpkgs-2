From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeronet-conservancy: init, zeronet: mark as vulnerable
Date: Sat, 21 May 2022 17:38:49 +0000
Message-ID: <173900.c1133710849@nixpkgs.nixlore.dev>
In-Reply-To: <173900@nixpkgs.nixlore.dev>
References: <173900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173900#issuecomment-1133710849
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The daemon works, but the web ui fails with

    WARNING - UiWSGIHandler error: TypeError: object of type 'generator' has no len() in UiServer.py line 39 > <gevent>/pywsgi.py line 946 > lib/gevent_ws/__init__.py line 271 > <gevent>/pywsgi.py line 932 > ...

Honestly I'd still merge since the module was broken anyway
