From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: strip any unrelated defsystem from the .asd
Date: Thu, 20 Oct 2022 15:53:49 +0000
Message-ID: <196818.c1285794220@nixpkgs.nixlore.dev>
In-Reply-To: <196818@nixpkgs.nixlore.dev>
References: <196818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196818#issuecomment-1285794220
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, here are the `cl-async` packages exposed through `lisp-modules-new`:

```
  cl-async = {
  cl-async-await = {
  cl-async-base = {
  cl-async-future = {
  cl-async-repl = {
  cl-async-ssl = {
  cl-async-test = {
  cl-async-util = {
```

In this PR I work around a problem this introduces, but before we merge it I'd say the real question is why do we do this?
