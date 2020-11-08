From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Sun, 08 Nov 2020 12:56:21 +0000
Message-ID: <103121.c723573897@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-723573897
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can reliably reproduce; could you type:

```
# systemd-analyze log-level debug
```

to enable debug logging

And see if the systemd logs on activation tell you more why it fails to set up the namespace?  Please share the resulting logs here.

For completions' sake; are you running any custom kernel, and/or custom kernel commandline arguments that could influence systemd? e.g.  cgroupsv2 enabled or not
