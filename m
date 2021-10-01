From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/maintainers-list: add Matrix IDs
Date: Fri, 01 Oct 2021 19:20:15 +0000
Message-ID: <140136.c932491073@nixpkgs.nixlore.dev>
In-Reply-To: <140136@nixpkgs.nixlore.dev>
References: <140136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140136#issuecomment-932491073
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For easy checking who's left to verify the following should work when executed in the browser console together with a jQuery inject extension

```js
const interacted = $('.author').toArray().map(e => $(e).text().trim())

const mentioned = $('.user-mention').toArray().map(e => $(e).text().trim().replace('@', ''))

const missing = mentioned.filter(u => interacted.indexOf(u) === -1)
```
