From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mackerel-agent: init at 0.69.3
Date: Sun, 30 Aug 2020 18:11:12 +0000
Message-ID: <96679.r478222269@nixpkgs.nixlore.dev>
In-Reply-To: <96679@nixpkgs.nixlore.dev>
References: <96679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96679#pullrequestreview-478222269
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for nixos modules, the commit is usually structured:
```
nixos/<name>:<message>
```
To comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please have the commit message name be of the format
```
<pkg-name>: <subject-line>
```
for more examples, please look at https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

in your case, the commit message should be:
```
nixos/mackeral-agent: init
```
