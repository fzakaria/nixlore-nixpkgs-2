From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.get-graphql-schema: init at 2.1.2
Date: Fri, 17 Jul 2020 13:39:53 +0000
Message-ID: <93179.c660112838@nixpkgs.nixlore.dev>
In-Reply-To: <93179@nixpkgs.nixlore.dev>
References: <93179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93179#issuecomment-660112838
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried preparing a branch adding graphql-inspector, installing it and running the `graphql-inspector introspect` command, but unfortunately, I get an error:

```
internal/modules/cjs/loader.js:969
  throw err;
  ^

Error: Cannot find module 'graphql'
```

I understand the maintenance concern, but given how simple the `get-graphql-schema` command is, it should work out just fine even without being updated. OTOH, graphql-inspector is a much bigger beast and while it would do the job as well if it were working, I'd rather have `get-graphql-schema` in than nothing at all.
