From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: support building on darwin
Date: Sun, 09 Aug 2020 12:50:17 +0000
Message-ID: <94873.c671048253@nixpkgs.nixlore.dev>
In-Reply-To: <94873@nixpkgs.nixlore.dev>
References: <94873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94873#issuecomment-671048253
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on Darwin
- [x] executables tested on Darwin
- [ ] all depending packages build

##### Possible improvements

```sh
> minio
NAME:
  minio - High Performance Object Storage

DESCRIPTION:
  Build high performance data infrastructure for machine learning, analytics and application data workloads with MinIO

USAGE:
  minio [FLAGS] COMMAND [ARGS...]

COMMANDS:
  server   start object storage server
  gateway  start object storage gateway

FLAGS:
  --certs-dir value, -S value  path to certs directory (default: "/Users/lclaude/.minio/certs")
  --quiet                      disable startup information
  --anonymous                  hide sensitive information from logging
  --json                       output server logs and startup information in json format
  --help, -h                   show help
  --version, -v                print the version

VERSION:
  DEVELOPMENT.GOGET
```

Can you try to provide a better version message?

##### Comments
