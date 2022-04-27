From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 14:00:03 +0000
Message-ID: <170550.c1111039624@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111039624
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the example repo posted by @DAlperin, I cannot continue due to missing dependencies:

```
❯ npm install
npm ERR! code ERESOLVE
npm ERR! ERESOLVE could not resolve
npm ERR! 
npm ERR! While resolving: react18-react-command-palette@0.16.5
npm ERR! Found: react@17.0.2
npm ERR! node_modules/react
npm ERR!   react@"^17.0.0" from the root project
npm ERR!   peer react@">=16.8" from @remix-run/server-runtime@1.4.1
npm ERR!   node_modules/@remix-run/node/node_modules/@remix-run/server-runtime
npm ERR!     @remix-run/server-runtime@"1.4.1" from @remix-run/node@1.4.1
npm ERR!     node_modules/@remix-run/node
npm ERR!       @remix-run/node@"^1.4.0" from the root project
npm ERR!       2 more (@remix-run/express, remix-redis-session)
npm ERR!   22 more (@remix-run/react, @remix-run/server-runtime, ...)
npm ERR! 
npm ERR! Could not resolve dependency:
npm ERR! peer react@"18.x" from react18-react-command-palette@0.16.5
npm ERR! node_modules/react18-react-command-palette
npm ERR!   react18-react-command-palette@"^0.16.4" from the root project
npm ERR! 
npm ERR! Conflicting peer dependency: react@18.1.0
npm ERR! node_modules/react
npm ERR!   peer react@"18.x" from react18-react-command-palette@0.16.5
npm ERR!   node_modules/react18-react-command-palette
npm ERR!     react18-react-command-palette@"^0.16.4" from the root project
npm ERR! 
npm ERR! Fix the upstream dependency conflict, or retry
npm ERR! this command with --force, or --legacy-peer-deps
npm ERR! to accept an incorrect (and potentially broken) dependency resolution.
npm ERR! 
npm ERR! See /home/pimeys/.npm/eresolve-report.txt for a full report.

npm ERR! A complete log of this run can be found in:
npm ERR!     /home/pimeys/.npm/_logs/2022-04-27T13_59_23_703Z-debug-0.log
```
