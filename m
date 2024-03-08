From: "Tom-T" <Tom-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: syncthing: add support for untrusted folders
Date: Fri, 08 Mar 2024 05:55:50 +0000
Message-ID: <121286.c1985083443@nixpkgs.nixlore.dev>
In-Reply-To: <121286@nixpkgs.nixlore.dev>
References: <121286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121286#issuecomment-1985083443
X-GitHub-Login: Tom-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit  Is that what you are using ? I'm trying something similar, but it isn't working. I'm not quite sure what to do. I've tried with and without the path, no joy.
![image](https://github.com/NixOS/nixpkgs/assets/6027840/d3f6d62c-34ea-4548-b25b-db5129c659ce)

For sops:
```
  sops.secrets.baks = {
    owner = "tom";
  };
```
