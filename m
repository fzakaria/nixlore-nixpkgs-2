From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openshift: init at 0.12.0
Date: Sun, 25 Apr 2021 11:23:09 +0000
Message-ID: <119960.c826307738@nixpkgs.nixlore.dev>
In-Reply-To: <119960@nixpkgs.nixlore.dev>
References: <119960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119960#issuecomment-826307738
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dunno if it is transient but seems like there is an issue with fetchPypi / pypi
```
curl -L https://pypi.io/packages/source/o/openshift/openshift-0.12.0.tar.gz                                                                                                                                                                            ~/home
<html>
<head><title>504 Gateway Time-out</title></head>
<body bgcolor="white">
<center><h1>504 Gateway Time-out</h1></center>
<hr><center>nginx/1.13.9</center>
</body>
</html>
```
