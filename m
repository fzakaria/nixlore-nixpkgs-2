From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Tue, 12 Jan 2021 20:07:43 +0000
Message-ID: <107933.c758906852@nixpkgs.nixlore.dev>
In-Reply-To: <107933@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#issuecomment-758906852
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a problem in the tests? I see some failures, but it looks like a (temporary?) network issue: 

```
SocketError: Failed to open TCP connection to rubygems.org:443 (getaddrinfo: Name or service not known): https://rubygems.org/downloads/minitest-5.14.2.gem
```

It's been about 2.5 weeks since Ruby 3.0 was released... is there anything else I can do to help push this along?
