From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Mon, 04 Jan 2021 12:02:36 +0000
Message-ID: <107286.c753936952@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-753936952
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I removed the brew versions and now I get

```
dom@MacBook-Pro sundials-C_serial-example % make
make
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_analytic.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_analytic_nonlin.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_brusselator.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_brusselator_fp.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_brusselator1D.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_heat1D.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_heat1D_adapt.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_KrylovDemo_prec.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_robertson.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_robertson_constraints.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_robertson_root.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_brusselator_mri.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_onewaycouple_mri.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_twowaycouple_mri.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_reaction_diffusion_mri.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_brusselator_1D_mri.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_kpr_mri.c
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_analytic ark_analytic.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_analytic_nonlin ark_analytic_nonlin.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_brusselator ark_brusselator.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_brusselator_fp ark_brusselator_fp.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_brusselator1D ark_brusselator1D.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_heat1D ark_heat1D.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_heat1D_adapt ark_heat1D_adapt.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_KrylovDemo_prec ark_KrylovDemo_prec.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_robertson ark_robertson.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_robertson_constraints ark_robertson_constraints.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_robertson_root ark_robertson_root.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_brusselator_mri ark_brusselator_mri.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_onewaycouple_mri ark_onewaycouple_mri.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_twowaycouple_mri ark_twowaycouple_mri.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_reaction_diffusion_mri ark_reaction_diffusion_mri.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_brusselator_1D_mri ark_brusselator_1D_mri.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -o ark_kpr_mri ark_kpr_mri.o  -O3 -DNDEBUG  -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib -lsundials_arkode -lsundials_nvecserial -lsundials_nvecmanyvector -lm -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
ld: warning: directory not found for option '-L/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib'
ld: library not found for -lsundials_arkode
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [examples] Error 1
```

`Makefile` contains

```
prefix       = /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1
exec_prefix  = /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1
includedir   = /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include
libdir       = /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib

CPP      = /nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang
CPPFLAGS = -O3 -DNDEBUG
CC       = /nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang
CFLAGS   = -O3 -DNDEBUG
LDFLAGS  = 
LIBS     =  -lm

LINKFLAGS = -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
```

I changed this to

```
prefix       = /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1
exec_prefix  = /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1
includedir   = /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include
libdir       = /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib

CPP      = /nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang
CPPFLAGS = -O3 -DNDEBUG
CC       = /nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang
CFLAGS   = -O3 -DNDEBUG
LDFLAGS  = 
LIBS     =  -lm

LINKFLAGS = -Wl,-rpath,/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib
```

and now everything builds but I get runtime errors such as

```
dom@MacBook-Pro sundials-C_serial-example % ./ark_analytic
./ark_analytic
dyld: Library not loaded: /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib/libsundials_arkode.4.dylib
  Referenced from: /Users/dom/sundials-C_serial-example/./ark_analytic
  Reason: image not found
zsh: abort      ./ark_analytic
```
