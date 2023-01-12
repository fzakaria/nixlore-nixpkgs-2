From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-rspamd-exporter broken on 22.11 and unstable
Date: Thu, 12 Jan 2023 17:20:39 +0000
Message-ID: <210390.c1380751287@nixpkgs.nixlore.dev>
In-Reply-To: <210390@nixpkgs.nixlore.dev>
References: <210390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210390#issuecomment-1380751287
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest/quickest way to fix this is probably to just wrap the current config in
```json
{
  "modules": {
    "default": ?
  }
}
```

That would fix the immediate issue AFAICT.
