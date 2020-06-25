From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.29 -> 7.2.31, 7.3.16 -> 7.3.19, 7.4.6 -> 7.4.7
Date: Thu, 25 Jun 2020 17:28:30 +0000
Message-ID: <91495.c649717632@nixpkgs.nixlore.dev>
In-Reply-To: <91495@nixpkgs.nixlore.dev>
References: <91495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91495#issuecomment-649717632
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin fails like this:

```
checking for xml2-config path... /usr/bin/xml2-config
/usr/bin/xml2-config: line 3: xcrun: command not found
/usr/bin/xml2-config: line 3: xcrun: command not found
/usr/bin/xml2-config: line 3: xcrun: command not found
```

This is definetely a packaging-bug on our side. However we should really get those updates to master IMHO. Will merge for now. Unless someone's faster, I can fix this issue later.
