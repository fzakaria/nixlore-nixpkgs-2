From: "wentam" <wentam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proycon-wayout: init at 0.1.3
Date: Sat, 15 Oct 2022 07:19:06 +0000
Message-ID: <192871.c1279682941@nixpkgs.nixlore.dev>
In-Reply-To: <192871@nixpkgs.nixlore.dev>
References: <192871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192871#issuecomment-1279682941
X-GitHub-Login: wentam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* version bump from 0.1.2 to 0.1.3 as it's been updated while this PR awaits review
* Rebased

In case it's useful, here's a script that can be used to test this on any wayland session:
```
(
while : ; do
  echo "foo"
  echo ""
  sleep 10
done
) | proycon-wayout -p --layer top
```
