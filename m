From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.63 -> 0.3.63
Date: Tue, 14 Mar 2023 20:15:54 +0000
Message-ID: <207895.c1468773492@nixpkgs.nixlore.dev>
In-Reply-To: <207895@nixpkgs.nixlore.dev>
References: <207895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207895#issuecomment-1468773492
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok this is the right thing. Doesn't matter how you create it:

```
❯❯❯ cat /etc/pipewire/pipewire.conf.d/99-custom.conf
{
   "context.properties": {
       "module.x11.bell": false 
   }
}
```


## Orginal

So I've read https://gist.github.com/K900/20fb1651d72411e3419d278bb29343ea and https://t.co/AB7Jvf8Lne

did:

```
$ cat /etc/pipewire/pipewire.conf.d/99-custom.conf
{
   module.x11.bell = false 
}
```

without success.

If someone figures this out let me know. Unfortunately I don't have time to fiddle with this now since I should have been working on different thing so for now the solution is never to turn on sound on the laptop :D
