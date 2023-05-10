From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.yojson: 2.0.2 -> 2.1.0
Date: Wed, 10 May 2023 08:46:09 +0000
Message-ID: <230567.c1541597636@nixpkgs.nixlore.dev>
In-Reply-To: <230567@nixpkgs.nixlore.dev>
References: <230567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230567#issuecomment-1541597636
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
File "src/libraries/utils/json.mll", line 374, characters 8-16:
Error: This expression has type
         (string list -> Yojson.Basic.t -> Yojson.Basic.t option,
          [> `Assoc of (String.t * Yojson.Basic.t) list
           | `List of Yojson.Basic.t list ]
          as 'a)
         Hashtbl.t =
           (string list -> Yojson.Basic.t -> Yojson.Basic.t option, 'a)
           Hashtbl.t
       but an expression was expected of type
         (Frama_c_kernel.Filepath.Normalized.t, Yojson.Basic.t) Hashtbl.t
       Type string list -> Yojson.Basic.t -> Yojson.Basic.t option
       is not compatible with type Frama_c_kernel.Filepath.Normalized.t       
```
