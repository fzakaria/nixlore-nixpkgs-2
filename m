From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud19: init at 19.0.0
Date: Wed, 03 Jun 2020 21:08:50 +0000
Message-ID: <89427.c638462577@nixpkgs.nixlore.dev>
In-Reply-To: <89427@nixpkgs.nixlore.dev>
References: <89427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89427#issuecomment-638462577
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 When I to access a file after the upgrade a get an error:

```
\"Exception\":\"Sabre\\\\DAV\\\\Exception\\\\ServiceUnavailable\",\"Message\":\"filesystem not setup\"
```

Running `systemctl restart phpfpm-nextcloud.service` seems to fix the issue.
