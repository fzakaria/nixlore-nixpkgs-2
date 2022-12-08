From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd with AD stopped working after upgrading to 22.11
Date: Thu, 08 Dec 2022 14:47:00 +0000
Message-ID: <204993.c1342846885@nixpkgs.nixlore.dev>
In-Reply-To: <204993@nixpkgs.nixlore.dev>
References: <204993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204993#issuecomment-1342846885
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hot fix: Currently in my AD backend config I have
```
ad_server = _srv_,dc01.<MY_ADs_FQDN>
```
If I change that to
```
ad_server = dc01.<MY_ADs_FQDN>
```
Then AD happily works. I'm currently in contact with our IT staff, possibly this is just a misconfiguration of our AD.
