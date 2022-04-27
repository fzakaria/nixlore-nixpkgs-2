From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 02:33:25 +0000
Message-ID: <170550.c1110467342@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1110467342
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested your example yet. But my project that uses prisma is working properly w/ 3.12.0.

Note: Prisma version has to be `exact`. Which `"prisma": "^3.12.0",` is not.

Make sure NPM is configured to use exact versions: `npm config set save-exact=true`

Remove the ^ from version, delete `package-lock.json`, delete `node_modules` folder, run `npm install`.

Also, run prisma client from `node_modules/.bin/prisma`.
(There is two prismas, NixOS's prisma, and node_module's client prisma.)

Await your feedback.
