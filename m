From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdt-language-server crashes on startup
Date: Fri, 19 May 2023 17:44:59 +0000
Message-ID: <232822.c1555023673@nixpkgs.nixlore.dev>
In-Reply-To: <232822@nixpkgs.nixlore.dev>
References: <232822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232822#issuecomment-1555023673
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the following configuration:

```lua
require("jdtls").start_or_attach({
    cmd = { "/etc/profiles/per-user/kylec/bin/jdt-language-server" },
    root_dir = vim.fs.dirname(vim.fs.find({ "gradlew", ".git", "mvnw" }, { upward = true })[1]),
})
```

I'm working on a Java compiler for an assignment.
