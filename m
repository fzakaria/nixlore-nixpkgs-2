From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.docplex: 2.15.194 -> 2.16.196
Date: Mon, 23 Nov 2020 11:42:29 +0000
Message-ID: <104353.c732109401@nixpkgs.nixlore.dev>
In-Reply-To: <104353@nixpkgs.nixlore.dev>
References: <104353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104353#issuecomment-732109401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/baa48rx71w5qw3iiy9sr64mbp4bn3w7l-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/jygw20kcqk6d7m2hgz84zlixdqxlk1vs-qiskit-aqua-fix-test-issue-1214.patch
patching file test/aqua/test_optimizers.py
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
Warning: 'classifiers' should be a list, got type 'tuple'
running bdist_wheel
running build
running build_py
package init file 'tools/__init__.py' not found (or not a regular file)
creating build
creating build/lib
creating build/lib/tools
copying tools/extract_deprecation.py -> build/lib/tools
copying tools/check_copyright_year.py -> build/lib/tools
package init file 'releasenotes/__init__.py' not found (or not a regular file)
package init file 'qiskit/__init__.py' not found (or not a regular file)
package init file 'docs/__init__.py' not found (or not a regular file)
creating build/lib/docs
copying docs/conf.py -> build/lib/docs
package init file 'releasenotes/notes/__init__.py' not found (or not a regular file)
creating build/lib/qiskit
creating build/lib/qiskit/optimization
copying qiskit/optimization/infinity.py -> build/lib/qiskit/optimization
copying qiskit/optimization/exceptions.py -> build/lib/qiskit/optimization
copying qiskit/optimization/_logging.py -> build/lib/qiskit/optimization
copying qiskit/optimization/__init__.py -> build/lib/qiskit/optimization
creating build/lib/qiskit/ml
copying qiskit/ml/_logging.py -> build/lib/qiskit/ml
copying qiskit/ml/__init__.py -> build/lib/qiskit/ml
creating build/lib/qiskit/finance
copying qiskit/finance/exceptions.py -> build/lib/qiskit/finance
copying qiskit/finance/_logging.py -> build/lib/qiskit/finance
copying qiskit/finance/__init__.py -> build/lib/qiskit/finance
creating build/lib/qiskit/chemistry
copying qiskit/chemistry/qmolecule.py -> build/lib/qiskit/chemistry
copying qiskit/chemistry/qiskit_chemistry_error.py -> build/lib/qiskit/chemistry
copying qiskit/chemistry/particle_hole.py -> build/lib/qiskit/chemistry
copying qiskit/chemistry/mp2info.py -> build/lib/qiskit/chemistry
copying qiskit/chemistry/fermionic_operator.py -> build/lib/qiskit/chemistry
copying qiskit/chemistry/bksf.py -> build/lib/qiskit/chemistry
copying qiskit/chemistry/_logging.py -> build/lib/qiskit/chemistry
copying qiskit/chemistry/__init__.py -> build/lib/qiskit/chemistry
creating build/lib/qiskit/aqua
copying qiskit/aqua/version.py -> build/lib/qiskit/aqua
copying qiskit/aqua/quantum_instance.py -> build/lib/qiskit/aqua
copying qiskit/aqua/aqua_globals.py -> build/lib/qiskit/aqua
copying qiskit/aqua/aqua_error.py -> build/lib/qiskit/aqua
copying qiskit/aqua/_logging.py -> build/lib/qiskit/aqua
copying qiskit/aqua/__init__.py -> build/lib/qiskit/aqua
creating build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/variable.py -> build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/quadratic_program_element.py -> build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/quadratic_program.py -> build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/quadratic_objective.py -> build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/quadratic_expression.py -> build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/quadratic_constraint.py -> build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/linear_expression.py -> build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/linear_constraint.py -> build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/constraint.py -> build/lib/qiskit/optimization/problems
copying qiskit/optimization/problems/__init__.py -> build/lib/qiskit/optimization/problems
creating build/lib/qiskit/optimization/converters
copying qiskit/optimization/converters/quadratic_program_to_qubo.py -> build/lib/qiskit/optimization/converters
copying qiskit/optimization/converters/quadratic_program_to_ising.py -> build/lib/qiskit/optimization/converters
copying qiskit/optimization/converters/quadratic_program_converter.py -> build/lib/qiskit/optimization/converters
copying qiskit/optimization/converters/linear_equality_to_penalty.py -> build/lib/qiskit/optimization/converters
copying qiskit/optimization/converters/ising_to_quadratic_program.py -> build/lib/qiskit/optimization/converters
copying qiskit/optimization/converters/integer_to_binary.py -> build/lib/qiskit/optimization/converters
copying qiskit/optimization/converters/inequality_to_equality.py -> build/lib/qiskit/optimization/converters
copying qiskit/optimization/converters/__init__.py -> build/lib/qiskit/optimization/converters
creating build/lib/qiskit/optimization/applications
copying qiskit/optimization/applications/__init__.py -> build/lib/qiskit/optimization/applications
creating build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/slsqp_optimizer.py -> build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/recursive_minimum_eigen_optimizer.py -> build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/optimization_algorithm.py -> build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/multistart_optimizer.py -> build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/minimum_eigen_optimizer.py -> build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/grover_optimizer.py -> build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/cplex_optimizer.py -> build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/cobyla_optimizer.py -> build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/admm_optimizer.py -> build/lib/qiskit/optimization/algorithms
copying qiskit/optimization/algorithms/__init__.py -> build/lib/qiskit/optimization/algorithms
creating build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/vertex_cover.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/vehicle_routing.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/tsp.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/stable_set.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/set_packing.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/partition.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/max_cut.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/knapsack.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/graph_partition.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/exact_cover.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/docplex.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/common.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/clique.py -> build/lib/qiskit/optimization/applications/ising
copying qiskit/optimization/applications/ising/__init__.py -> build/lib/qiskit/optimization/applications/ising
creating build/lib/qiskit/ml/datasets
copying qiskit/ml/datasets/wine.py -> build/lib/qiskit/ml/datasets
copying qiskit/ml/datasets/iris.py -> build/lib/qiskit/ml/datasets
copying qiskit/ml/datasets/gaussian.py -> build/lib/qiskit/ml/datasets
copying qiskit/ml/datasets/digits.py -> build/lib/qiskit/ml/datasets
copying qiskit/ml/datasets/breast_cancer.py -> build/lib/qiskit/ml/datasets
copying qiskit/ml/datasets/ad_hoc.py -> build/lib/qiskit/ml/datasets
copying qiskit/ml/datasets/__init__.py -> build/lib/qiskit/ml/datasets
creating build/lib/qiskit/finance/data_providers
copying qiskit/finance/data_providers/yahoo_data_provider.py -> build/lib/qiskit/finance/data_providers
copying qiskit/finance/data_providers/wikipedia_data_provider.py -> build/lib/qiskit/finance/data_providers
copying qiskit/finance/data_providers/random_data_provider.py -> build/lib/qiskit/finance/data_providers
copying qiskit/finance/data_providers/exchange_data_provider.py -> build/lib/qiskit/finance/data_providers
copying qiskit/finance/data_providers/data_on_demand_provider.py -> build/lib/qiskit/finance/data_providers
copying qiskit/finance/data_providers/_base_data_provider.py -> build/lib/qiskit/finance/data_providers
copying qiskit/finance/data_providers/__init__.py -> build/lib/qiskit/finance/data_providers
creating build/lib/qiskit/finance/components
copying qiskit/finance/components/__init__.py -> build/lib/qiskit/finance/components
creating build/lib/qiskit/finance/applications
copying qiskit/finance/applications/__init__.py -> build/lib/qiskit/finance/applications
creating build/lib/qiskit/finance/components/uncertainty_problems
copying qiskit/finance/components/uncertainty_problems/fixed_income_expected_value.py -> build/lib/qiskit/finance/components/uncertainty_problems
copying qiskit/finance/components/uncertainty_problems/european_call_expected_value.py -> build/lib/qiskit/finance/components/uncertainty_problems
copying qiskit/finance/components/uncertainty_problems/european_call_delta.py -> build/lib/qiskit/finance/components/uncertainty_problems
copying qiskit/finance/components/uncertainty_problems/__init__.py -> build/lib/qiskit/finance/components/uncertainty_problems
creating build/lib/qiskit/finance/applications/ising
copying qiskit/finance/applications/ising/portfolio_diversification.py -> build/lib/qiskit/finance/applications/ising
copying qiskit/finance/applications/ising/portfolio.py -> build/lib/qiskit/finance/applications/ising
copying qiskit/finance/applications/ising/__init__.py -> build/lib/qiskit/finance/applications/ising
creating build/lib/qiskit/chemistry/drivers
copying qiskit/chemistry/drivers/_basedriver.py -> build/lib/qiskit/chemistry/drivers
copying qiskit/chemistry/drivers/__init__.py -> build/lib/qiskit/chemistry/drivers
creating build/lib/qiskit/chemistry/core
copying qiskit/chemistry/core/hamiltonian.py -> build/lib/qiskit/chemistry/core
copying qiskit/chemistry/core/chemistry_operator.py -> build/lib/qiskit/chemistry/core
copying qiskit/chemistry/core/__init__.py -> build/lib/qiskit/chemistry/core
creating build/lib/qiskit/chemistry/components
copying qiskit/chemistry/components/__init__.py -> build/lib/qiskit/chemistry/components
creating build/lib/qiskit/chemistry/applications
copying qiskit/chemistry/applications/molecular_ground_state_energy.py -> build/lib/qiskit/chemistry/applications
copying qiskit/chemistry/applications/__init__.py -> build/lib/qiskit/chemistry/applications
creating build/lib/qiskit/chemistry/algorithms
copying qiskit/chemistry/algorithms/__init__.py -> build/lib/qiskit/chemistry/algorithms
creating build/lib/qiskit/chemistry/drivers/pyscfd
copying qiskit/chemistry/drivers/pyscfd/pyscfdriver.py -> build/lib/qiskit/chemistry/drivers/pyscfd
copying qiskit/chemistry/drivers/pyscfd/integrals.py -> build/lib/qiskit/chemistry/drivers/pyscfd
copying qiskit/chemistry/drivers/pyscfd/__init__.py -> build/lib/qiskit/chemistry/drivers/pyscfd
creating build/lib/qiskit/chemistry/drivers/pyquanted
copying qiskit/chemistry/drivers/pyquanted/pyquantedriver.py -> build/lib/qiskit/chemistry/drivers/pyquanted
copying qiskit/chemistry/drivers/pyquanted/integrals.py -> build/lib/qiskit/chemistry/drivers/pyquanted
copying qiskit/chemistry/drivers/pyquanted/__init__.py -> build/lib/qiskit/chemistry/drivers/pyquanted
creating build/lib/qiskit/chemistry/drivers/psi4d
copying qiskit/chemistry/drivers/psi4d/psi4driver.py -> build/lib/qiskit/chemistry/drivers/psi4d
copying qiskit/chemistry/drivers/psi4d/__init__.py -> build/lib/qiskit/chemistry/drivers/psi4d
creating build/lib/qiskit/chemistry/drivers/hdf5d
copying qiskit/chemistry/drivers/hdf5d/hdf5driver.py -> build/lib/qiskit/chemistry/drivers/hdf5d
copying qiskit/chemistry/drivers/hdf5d/__init__.py -> build/lib/qiskit/chemistry/drivers/hdf5d
creating build/lib/qiskit/chemistry/drivers/gaussiand
copying qiskit/chemistry/drivers/gaussiand/gaussiandriver.py -> build/lib/qiskit/chemistry/drivers/gaussiand
copying qiskit/chemistry/drivers/gaussiand/__init__.py -> build/lib/qiskit/chemistry/drivers/gaussiand
creating build/lib/qiskit/chemistry/drivers/fcidumpd
copying qiskit/chemistry/drivers/fcidumpd/parser.py -> build/lib/qiskit/chemistry/drivers/fcidumpd
copying qiskit/chemistry/drivers/fcidumpd/fcidumpdriver.py -> build/lib/qiskit/chemistry/drivers/fcidumpd
copying qiskit/chemistry/drivers/fcidumpd/dumper.py -> build/lib/qiskit/chemistry/drivers/fcidumpd
copying qiskit/chemistry/drivers/fcidumpd/__init__.py -> build/lib/qiskit/chemistry/drivers/fcidumpd
creating build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/__init__.py -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/QCOpMat.py -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/QCMatEl.py -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
creating build/lib/qiskit/chemistry/components/variational_forms
copying qiskit/chemistry/components/variational_forms/uccsd.py -> build/lib/qiskit/chemistry/components/variational_forms
copying qiskit/chemistry/components/variational_forms/__init__.py -> build/lib/qiskit/chemistry/components/variational_forms
creating build/lib/qiskit/chemistry/components/initial_states
copying qiskit/chemistry/components/initial_states/hartree_fock.py -> build/lib/qiskit/chemistry/components/initial_states
copying qiskit/chemistry/components/initial_states/__init__.py -> build/lib/qiskit/chemistry/components/initial_states
creating build/lib/qiskit/chemistry/algorithms/minimum_eigen_solvers
copying qiskit/chemistry/algorithms/minimum_eigen_solvers/vqe_adapt.py -> build/lib/qiskit/chemistry/algorithms/minimum_eigen_solvers
copying qiskit/chemistry/algorithms/minimum_eigen_solvers/__init__.py -> build/lib/qiskit/chemistry/algorithms/minimum_eigen_solvers
creating build/lib/qiskit/chemistry/algorithms/eigen_solvers
copying qiskit/chemistry/algorithms/eigen_solvers/q_equation_of_motion.py -> build/lib/qiskit/chemistry/algorithms/eigen_solvers
copying qiskit/chemistry/algorithms/eigen_solvers/q_eom_vqe.py -> build/lib/qiskit/chemistry/algorithms/eigen_solvers
copying qiskit/chemistry/algorithms/eigen_solvers/q_eom_ee.py -> build/lib/qiskit/chemistry/algorithms/eigen_solvers
copying qiskit/chemistry/algorithms/eigen_solvers/__init__.py -> build/lib/qiskit/chemistry/algorithms/eigen_solvers
creating build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/validation.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/tensor_product.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/subsystem.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/run_circuits.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/random_matrix_generator.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/qp_solver.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/measurement_error_mitigation.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/entangler_map.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/decimal_to_binary.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/dataset_helper.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/controlled_circuit.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/circuit_utils.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/circuit_factory.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/backend_utils.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/arithmetic.py -> build/lib/qiskit/aqua/utils
copying qiskit/aqua/utils/__init__.py -> build/lib/qiskit/aqua/utils
creating build/lib/qiskit/aqua/operators
copying qiskit/aqua/operators/operator_globals.py -> build/lib/qiskit/aqua/operators
copying qiskit/aqua/operators/operator_base.py -> build/lib/qiskit/aqua/operators
copying qiskit/aqua/operators/__init__.py -> build/lib/qiskit/aqua/operators
creating build/lib/qiskit/aqua/components
copying qiskit/aqua/components/__init__.py -> build/lib/qiskit/aqua/components
creating build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/weighted_sum_operator.py -> build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/statevector_circuit.py -> build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/polynomial_rotation.py -> build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/piecewise_linear_rotation.py -> build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/phase_estimation_circuit.py -> build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/linear_rotation.py -> build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/fourier_transform_circuits.py -> build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/fixed_value_comparator.py -> build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/boolean_logical_circuits.py -> build/lib/qiskit/aqua/circuits
copying qiskit/aqua/circuits/__init__.py -> build/lib/qiskit/aqua/circuits
creating build/lib/qiskit/aqua/algorithms
copying qiskit/aqua/algorithms/vq_algorithm.py -> build/lib/qiskit/aqua/algorithms
copying qiskit/aqua/algorithms/quantum_algorithm.py -> build/lib/qiskit/aqua/algorithms
copying qiskit/aqua/algorithms/classical_algorithm.py -> build/lib/qiskit/aqua/algorithms
copying qiskit/aqua/algorithms/algorithm_result.py -> build/lib/qiskit/aqua/algorithms
copying qiskit/aqua/algorithms/__init__.py -> build/lib/qiskit/aqua/algorithms
creating build/lib/qiskit/aqua/operators/state_fns
copying qiskit/aqua/operators/state_fns/vector_state_fn.py -> build/lib/qiskit/aqua/operators/state_fns
copying qiskit/aqua/operators/state_fns/state_fn.py -> build/lib/qiskit/aqua/operators/state_fns
copying qiskit/aqua/operators/state_fns/operator_state_fn.py -> build/lib/qiskit/aqua/operators/state_fns
copying qiskit/aqua/operators/state_fns/dict_state_fn.py -> build/lib/qiskit/aqua/operators/state_fns
copying qiskit/aqua/operators/state_fns/circuit_state_fn.py -> build/lib/qiskit/aqua/operators/state_fns
copying qiskit/aqua/operators/state_fns/__init__.py -> build/lib/qiskit/aqua/operators/state_fns
creating build/lib/qiskit/aqua/operators/primitive_ops
copying qiskit/aqua/operators/primitive_ops/primitive_op.py -> build/lib/qiskit/aqua/operators/primitive_ops
copying qiskit/aqua/operators/primitive_ops/pauli_op.py -> build/lib/qiskit/aqua/operators/primitive_ops
copying qiskit/aqua/operators/primitive_ops/matrix_op.py -> build/lib/qiskit/aqua/operators/primitive_ops
copying qiskit/aqua/operators/primitive_ops/circuit_op.py -> build/lib/qiskit/aqua/operators/primitive_ops
copying qiskit/aqua/operators/primitive_ops/__init__.py -> build/lib/qiskit/aqua/operators/primitive_ops
creating build/lib/qiskit/aqua/operators/list_ops
copying qiskit/aqua/operators/list_ops/tensored_op.py -> build/lib/qiskit/aqua/operators/list_ops
copying qiskit/aqua/operators/list_ops/summed_op.py -> build/lib/qiskit/aqua/operators/list_ops
copying qiskit/aqua/operators/list_ops/list_op.py -> build/lib/qiskit/aqua/operators/list_ops
copying qiskit/aqua/operators/list_ops/composed_op.py -> build/lib/qiskit/aqua/operators/list_ops
copying qiskit/aqua/operators/list_ops/__init__.py -> build/lib/qiskit/aqua/operators/list_ops
creating build/lib/qiskit/aqua/operators/legacy
copying qiskit/aqua/operators/legacy/weighted_pauli_operator.py -> build/lib/qiskit/aqua/operators/legacy
copying qiskit/aqua/operators/legacy/tpb_grouped_weighted_pauli_operator.py -> build/lib/qiskit/aqua/operators/legacy
copying qiskit/aqua/operators/legacy/pauli_graph.py -> build/lib/qiskit/aqua/operators/legacy
copying qiskit/aqua/operators/legacy/op_converter.py -> build/lib/qiskit/aqua/operators/legacy
copying qiskit/aqua/operators/legacy/matrix_operator.py -> build/lib/qiskit/aqua/operators/legacy
copying qiskit/aqua/operators/legacy/common.py -> build/lib/qiskit/aqua/operators/legacy
copying qiskit/aqua/operators/legacy/base_operator.py -> build/lib/qiskit/aqua/operators/legacy
copying qiskit/aqua/operators/legacy/__init__.py -> build/lib/qiskit/aqua/operators/legacy
creating build/lib/qiskit/aqua/operators/expectations
copying qiskit/aqua/operators/expectations/pauli_expectation.py -> build/lib/qiskit/aqua/operators/expectations
copying qiskit/aqua/operators/expectations/matrix_expectation.py -> build/lib/qiskit/aqua/operators/expectations
copying qiskit/aqua/operators/expectations/expectation_factory.py -> build/lib/qiskit/aqua/operators/expectations
copying qiskit/aqua/operators/expectations/expectation_base.py -> build/lib/qiskit/aqua/operators/expectations
copying qiskit/aqua/operators/expectations/aer_pauli_expectation.py -> build/lib/qiskit/aqua/operators/expectations
copying qiskit/aqua/operators/expectations/__init__.py -> build/lib/qiskit/aqua/operators/expectations
creating build/lib/qiskit/aqua/operators/evolutions
copying qiskit/aqua/operators/evolutions/pauli_trotter_evolution.py -> build/lib/qiskit/aqua/operators/evolutions
copying qiskit/aqua/operators/evolutions/matrix_evolution.py -> build/lib/qiskit/aqua/operators/evolutions
copying qiskit/aqua/operators/evolutions/evolved_op.py -> build/lib/qiskit/aqua/operators/evolutions
copying qiskit/aqua/operators/evolutions/evolution_factory.py -> build/lib/qiskit/aqua/operators/evolutions
copying qiskit/aqua/operators/evolutions/evolution_base.py -> build/lib/qiskit/aqua/operators/evolutions
copying qiskit/aqua/operators/evolutions/__init__.py -> build/lib/qiskit/aqua/operators/evolutions
creating build/lib/qiskit/aqua/operators/converters
copying qiskit/aqua/operators/converters/pauli_basis_change.py -> build/lib/qiskit/aqua/operators/converters
copying qiskit/aqua/operators/converters/dict_to_circuit_sum.py -> build/lib/qiskit/aqua/operators/converters
copying qiskit/aqua/operators/converters/converter_base.py -> build/lib/qiskit/aqua/operators/converters
copying qiskit/aqua/operators/converters/circuit_sampler.py -> build/lib/qiskit/aqua/operators/converters
copying qiskit/aqua/operators/converters/abelian_grouper.py -> build/lib/qiskit/aqua/operators/converters
copying qiskit/aqua/operators/converters/__init__.py -> build/lib/qiskit/aqua/operators/converters
creating build/lib/qiskit/aqua/operators/evolutions/trotterizations
copying qiskit/aqua/operators/evolutions/trotterizations/trotterization_factory.py -> build/lib/qiskit/aqua/operators/evolutions/trotterizations
copying qiskit/aqua/operators/evolutions/trotterizations/trotterization_base.py -> build/lib/qiskit/aqua/operators/evolutions/trotterizations
copying qiskit/aqua/operators/evolutions/trotterizations/trotter.py -> build/lib/qiskit/aqua/operators/evolutions/trotterizations
copying qiskit/aqua/operators/evolutions/trotterizations/suzuki.py -> build/lib/qiskit/aqua/operators/evolutions/trotterizations
copying qiskit/aqua/operators/evolutions/trotterizations/qdrift.py -> build/lib/qiskit/aqua/operators/evolutions/trotterizations
copying qiskit/aqua/operators/evolutions/trotterizations/__init__.py -> build/lib/qiskit/aqua/operators/evolutions/trotterizations
creating build/lib/qiskit/aqua/components/variational_forms
copying qiskit/aqua/components/variational_forms/variational_form.py -> build/lib/qiskit/aqua/components/variational_forms
copying qiskit/aqua/components/variational_forms/swaprz.py -> build/lib/qiskit/aqua/components/variational_forms
copying qiskit/aqua/components/variational_forms/ryrz.py -> build/lib/qiskit/aqua/components/variational_forms
copying qiskit/aqua/components/variational_forms/ry.py -> build/lib/qiskit/aqua/components/variational_forms
copying qiskit/aqua/components/variational_forms/__init__.py -> build/lib/qiskit/aqua/components/variational_forms
creating build/lib/qiskit/aqua/components/uncertainty_problems
copying qiskit/aqua/components/uncertainty_problems/univariate_problem.py -> build/lib/qiskit/aqua/components/uncertainty_problems
copying qiskit/aqua/components/uncertainty_problems/univariate_piecewise_linear_objective.py -> build/lib/qiskit/aqua/components/uncertainty_problems
copying qiskit/aqua/components/uncertainty_problems/uncertainty_problem.py -> build/lib/qiskit/aqua/components/uncertainty_problems
copying qiskit/aqua/components/uncertainty_problems/multivariate_problem.py -> build/lib/qiskit/aqua/components/uncertainty_problems
copying qiskit/aqua/components/uncertainty_problems/__init__.py -> build/lib/qiskit/aqua/components/uncertainty_problems
creating build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/univariate_variational_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/univariate_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/uniform_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/uncertainty_model.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/normal_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/multivariate_variational_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/multivariate_uniform_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/multivariate_normal_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/multivariate_log_normal_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/multivariate_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/log_normal_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/gaussian_conditional_independence_model.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/bernoulli_distribution.py -> build/lib/qiskit/aqua/components/uncertainty_models
copying qiskit/aqua/components/uncertainty_models/__init__.py -> build/lib/qiskit/aqua/components/uncertainty_models
creating build/lib/qiskit/aqua/components/reciprocals
copying qiskit/aqua/components/reciprocals/reciprocal.py -> build/lib/qiskit/aqua/components/reciprocals
copying qiskit/aqua/components/reciprocals/lookup_rotation.py -> build/lib/qiskit/aqua/components/reciprocals
copying qiskit/aqua/components/reciprocals/long_division.py -> build/lib/qiskit/aqua/components/reciprocals
copying qiskit/aqua/components/reciprocals/__init__.py -> build/lib/qiskit/aqua/components/reciprocals
creating build/lib/qiskit/aqua/components/qfts
copying qiskit/aqua/components/qfts/standard.py -> build/lib/qiskit/aqua/components/qfts
copying qiskit/aqua/components/qfts/qft.py -> build/lib/qiskit/aqua/components/qfts
copying qiskit/aqua/components/qfts/approximate.py -> build/lib/qiskit/aqua/components/qfts
copying qiskit/aqua/components/qfts/__init__.py -> build/lib/qiskit/aqua/components/qfts
creating build/lib/qiskit/aqua/components/oracles
copying qiskit/aqua/components/oracles/truth_table_oracle.py -> build/lib/qiskit/aqua/components/oracles
copying qiskit/aqua/components/oracles/oracle.py -> build/lib/qiskit/aqua/components/oracles
copying qiskit/aqua/components/oracles/logical_expression_oracle.py -> build/lib/qiskit/aqua/components/oracles
copying qiskit/aqua/components/oracles/custom_circuit_oracle.py -> build/lib/qiskit/aqua/components/oracles
copying qiskit/aqua/components/oracles/ast_utils.py -> build/lib/qiskit/aqua/components/oracles
copying qiskit/aqua/components/oracles/__init__.py -> build/lib/qiskit/aqua/components/oracles
creating build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/tnc.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/spsa.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/slsqp.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/powell.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/p_bfgs.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/optimizer.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/nft.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/nelder_mead.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/l_bfgs_b.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/gsls.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/cobyla.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/cg.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/aqgd.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/adam_amsgrad.py -> build/lib/qiskit/aqua/components/optimizers
copying qiskit/aqua/components/optimizers/__init__.py -> build/lib/qiskit/aqua/components/optimizers
creating build/lib/qiskit/aqua/components/neural_networks
copying qiskit/aqua/components/neural_networks/quantum_generator.py -> build/lib/qiskit/aqua/components/neural_networks
copying qiskit/aqua/components/neural_networks/pytorch_discriminator.py -> build/lib/qiskit/aqua/components/neural_networks
copying qiskit/aqua/components/neural_networks/numpy_discriminator.py -> build/lib/qiskit/aqua/components/neural_networks
copying qiskit/aqua/components/neural_networks/generative_network.py -> build/lib/qiskit/aqua/components/neural_networks
copying qiskit/aqua/components/neural_networks/discriminative_network.py -> build/lib/qiskit/aqua/components/neural_networks
copying qiskit/aqua/components/neural_networks/_pytorch_discriminator_net.py -> build/lib/qiskit/aqua/components/neural_networks
copying qiskit/aqua/components/neural_networks/__init__.py -> build/lib/qiskit/aqua/components/neural_networks
creating build/lib/qiskit/aqua/components/multiclass_extensions
copying qiskit/aqua/components/multiclass_extensions/one_against_rest.py -> build/lib/qiskit/aqua/components/multiclass_extensions
copying qiskit/aqua/components/multiclass_extensions/multiclass_extension.py -> build/lib/qiskit/aqua/components/multiclass_extensions
copying qiskit/aqua/components/multiclass_extensions/estimator.py -> build/lib/qiskit/aqua/components/multiclass_extensions
copying qiskit/aqua/components/multiclass_extensions/error_correcting_code.py -> build/lib/qiskit/aqua/components/multiclass_extensions
copying qiskit/aqua/components/multiclass_extensions/all_pairs.py -> build/lib/qiskit/aqua/components/multiclass_extensions
copying qiskit/aqua/components/multiclass_extensions/__init__.py -> build/lib/qiskit/aqua/components/multiclass_extensions
creating build/lib/qiskit/aqua/components/iqfts
copying qiskit/aqua/components/iqfts/standard.py -> build/lib/qiskit/aqua/components/iqfts
copying qiskit/aqua/components/iqfts/iqft.py -> build/lib/qiskit/aqua/components/iqfts
copying qiskit/aqua/components/iqfts/approximate.py -> build/lib/qiskit/aqua/components/iqfts
copying qiskit/aqua/components/iqfts/__init__.py -> build/lib/qiskit/aqua/components/iqfts
creating build/lib/qiskit/aqua/components/initial_states
copying qiskit/aqua/components/initial_states/zero.py -> build/lib/qiskit/aqua/components/initial_states
copying qiskit/aqua/components/initial_states/var_form_based.py -> build/lib/qiskit/aqua/components/initial_states
copying qiskit/aqua/components/initial_states/initial_state.py -> build/lib/qiskit/aqua/components/initial_states
copying qiskit/aqua/components/initial_states/custom.py -> build/lib/qiskit/aqua/components/initial_states
copying qiskit/aqua/components/initial_states/__init__.py -> build/lib/qiskit/aqua/components/initial_states
creating build/lib/qiskit/aqua/components/feature_maps
copying qiskit/aqua/components/feature_maps/second_order_expansion.py -> build/lib/qiskit/aqua/components/feature_maps
copying qiskit/aqua/components/feature_maps/raw_feature_vector.py -> build/lib/qiskit/aqua/components/feature_maps
copying qiskit/aqua/components/feature_maps/pauli_z_expansion.py -> build/lib/qiskit/aqua/components/feature_maps
copying qiskit/aqua/components/feature_maps/pauli_expansion.py -> build/lib/qiskit/aqua/components/feature_maps
copying qiskit/aqua/components/feature_maps/first_order_expansion.py -> build/lib/qiskit/aqua/components/feature_maps
copying qiskit/aqua/components/feature_maps/feature_map.py -> build/lib/qiskit/aqua/components/feature_maps
copying qiskit/aqua/components/feature_maps/data_mapping.py -> build/lib/qiskit/aqua/components/feature_maps
copying qiskit/aqua/components/feature_maps/__init__.py -> build/lib/qiskit/aqua/components/feature_maps
creating build/lib/qiskit/aqua/components/eigs
copying qiskit/aqua/components/eigs/eigs_qpe.py -> build/lib/qiskit/aqua/components/eigs
copying qiskit/aqua/components/eigs/eigs.py -> build/lib/qiskit/aqua/components/eigs
copying qiskit/aqua/components/eigs/__init__.py -> build/lib/qiskit/aqua/components/eigs
creating build/lib/qiskit/aqua/components/optimizers/nlopts
copying qiskit/aqua/components/optimizers/nlopts/nloptimizer.py -> build/lib/qiskit/aqua/components/optimizers/nlopts
copying qiskit/aqua/components/optimizers/nlopts/isres.py -> build/lib/qiskit/aqua/components/optimizers/nlopts
copying qiskit/aqua/components/optimizers/nlopts/esch.py -> build/lib/qiskit/aqua/components/optimizers/nlopts
copying qiskit/aqua/components/optimizers/nlopts/direct_l_rand.py -> build/lib/qiskit/aqua/components/optimizers/nlopts
copying qiskit/aqua/components/optimizers/nlopts/direct_l.py -> build/lib/qiskit/aqua/components/optimizers/nlopts
copying qiskit/aqua/components/optimizers/nlopts/crs.py -> build/lib/qiskit/aqua/components/optimizers/nlopts
copying qiskit/aqua/components/optimizers/nlopts/__init__.py -> build/lib/qiskit/aqua/components/optimizers/nlopts
creating build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers
copying qiskit/aqua/algorithms/minimum_eigen_solvers/vqe.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers
copying qiskit/aqua/algorithms/minimum_eigen_solvers/qpe.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers
copying qiskit/aqua/algorithms/minimum_eigen_solvers/numpy_minimum_eigen_solver.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers
copying qiskit/aqua/algorithms/minimum_eigen_solvers/minimum_eigen_solver.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers
copying qiskit/aqua/algorithms/minimum_eigen_solvers/iqpe.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers
copying qiskit/aqua/algorithms/minimum_eigen_solvers/__init__.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers
creating build/lib/qiskit/aqua/algorithms/linear_solvers
copying qiskit/aqua/algorithms/linear_solvers/numpy_ls_solver.py -> build/lib/qiskit/aqua/algorithms/linear_solvers
copying qiskit/aqua/algorithms/linear_solvers/hhl.py -> build/lib/qiskit/aqua/algorithms/linear_solvers
copying qiskit/aqua/algorithms/linear_solvers/__init__.py -> build/lib/qiskit/aqua/algorithms/linear_solvers
creating build/lib/qiskit/aqua/algorithms/factorizers
copying qiskit/aqua/algorithms/factorizers/shor.py -> build/lib/qiskit/aqua/algorithms/factorizers
copying qiskit/aqua/algorithms/factorizers/__init__.py -> build/lib/qiskit/aqua/algorithms/factorizers
creating build/lib/qiskit/aqua/algorithms/eigen_solvers
copying qiskit/aqua/algorithms/eigen_solvers/numpy_eigen_solver.py -> build/lib/qiskit/aqua/algorithms/eigen_solvers
copying qiskit/aqua/algorithms/eigen_solvers/eigen_solver_result.py -> build/lib/qiskit/aqua/algorithms/eigen_solvers
copying qiskit/aqua/algorithms/eigen_solvers/__init__.py -> build/lib/qiskit/aqua/algorithms/eigen_solvers
creating build/lib/qiskit/aqua/algorithms/education
copying qiskit/aqua/algorithms/education/simon.py -> build/lib/qiskit/aqua/algorithms/education
copying qiskit/aqua/algorithms/education/eoh.py -> build/lib/qiskit/aqua/algorithms/education
copying qiskit/aqua/algorithms/education/deutsch_jozsa.py -> build/lib/qiskit/aqua/algorithms/education
copying qiskit/aqua/algorithms/education/bernstein_vazirani.py -> build/lib/qiskit/aqua/algorithms/education
copying qiskit/aqua/algorithms/education/__init__.py -> build/lib/qiskit/aqua/algorithms/education
creating build/lib/qiskit/aqua/algorithms/distribution_learners
copying qiskit/aqua/algorithms/distribution_learners/qgan.py -> build/lib/qiskit/aqua/algorithms/distribution_learners
copying qiskit/aqua/algorithms/distribution_learners/__init__.py -> build/lib/qiskit/aqua/algorithms/distribution_learners
creating build/lib/qiskit/aqua/algorithms/classifiers
copying qiskit/aqua/algorithms/classifiers/vqc.py -> build/lib/qiskit/aqua/algorithms/classifiers
copying qiskit/aqua/algorithms/classifiers/__init__.py -> build/lib/qiskit/aqua/algorithms/classifiers
creating build/lib/qiskit/aqua/algorithms/amplitude_estimators
copying qiskit/aqua/algorithms/amplitude_estimators/s_psi_0_reflection.py -> build/lib/qiskit/aqua/algorithms/amplitude_estimators
copying qiskit/aqua/algorithms/amplitude_estimators/s_0_reflection.py -> build/lib/qiskit/aqua/algorithms/amplitude_estimators
copying qiskit/aqua/algorithms/amplitude_estimators/q_factory.py -> build/lib/qiskit/aqua/algorithms/amplitude_estimators
copying qiskit/aqua/algorithms/amplitude_estimators/mlae.py -> build/lib/qiskit/aqua/algorithms/amplitude_estimators
copying qiskit/aqua/algorithms/amplitude_estimators/iqae.py -> build/lib/qiskit/aqua/algorithms/amplitude_estimators
copying qiskit/aqua/algorithms/amplitude_estimators/ae_utils.py -> build/lib/qiskit/aqua/algorithms/amplitude_estimators
copying qiskit/aqua/algorithms/amplitude_estimators/ae_algorithm.py -> build/lib/qiskit/aqua/algorithms/amplitude_estimators
copying qiskit/aqua/algorithms/amplitude_estimators/ae.py -> build/lib/qiskit/aqua/algorithms/amplitude_estimators
copying qiskit/aqua/algorithms/amplitude_estimators/__init__.py -> build/lib/qiskit/aqua/algorithms/amplitude_estimators
creating build/lib/qiskit/aqua/algorithms/amplitude_amplifiers
copying qiskit/aqua/algorithms/amplitude_amplifiers/grover.py -> build/lib/qiskit/aqua/algorithms/amplitude_amplifiers
copying qiskit/aqua/algorithms/amplitude_amplifiers/__init__.py -> build/lib/qiskit/aqua/algorithms/amplitude_amplifiers
creating build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa
copying qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa/var_form.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa
copying qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa/qaoa.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa
copying qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa/__init__.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa
creating build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex
copying qiskit/aqua/algorithms/minimum_eigen_solvers/cplex/simple_cplex.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex
copying qiskit/aqua/algorithms/minimum_eigen_solvers/cplex/classical_cplex.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex
copying qiskit/aqua/algorithms/minimum_eigen_solvers/cplex/__init__.py -> build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex
creating build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying qiskit/aqua/algorithms/classifiers/sklearn_svm/sklearn_svm.py -> build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying qiskit/aqua/algorithms/classifiers/sklearn_svm/_sklearn_svm_multiclass.py -> build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying qiskit/aqua/algorithms/classifiers/sklearn_svm/_sklearn_svm_binary.py -> build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying qiskit/aqua/algorithms/classifiers/sklearn_svm/_sklearn_svm_abc.py -> build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying qiskit/aqua/algorithms/classifiers/sklearn_svm/_rbf_svc_estimator.py -> build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying qiskit/aqua/algorithms/classifiers/sklearn_svm/__init__.py -> build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm
creating build/lib/qiskit/aqua/algorithms/classifiers/qsvm
copying qiskit/aqua/algorithms/classifiers/qsvm/qsvm.py -> build/lib/qiskit/aqua/algorithms/classifiers/qsvm
copying qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_multiclass.py -> build/lib/qiskit/aqua/algorithms/classifiers/qsvm
copying qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_estimator.py -> build/lib/qiskit/aqua/algorithms/classifiers/qsvm
copying qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_binary.py -> build/lib/qiskit/aqua/algorithms/classifiers/qsvm
copying qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_abc.py -> build/lib/qiskit/aqua/algorithms/classifiers/qsvm
copying qiskit/aqua/algorithms/classifiers/qsvm/__init__.py -> build/lib/qiskit/aqua/algorithms/classifiers/qsvm
package init file 'docs/images/__init__.py' not found (or not a regular file)
package init file 'docs/apidocs/__init__.py' not found (or not a regular file)
package init file 'docs/_templates/__init__.py' not found (or not a regular file)
package init file 'docs/_static/__init__.py' not found (or not a regular file)
package init file 'docs/_templates/autosummary/__init__.py' not found (or not a regular file)
running egg_info
creating qiskit_aqua.egg-info
writing qiskit_aqua.egg-info/PKG-INFO
writing dependency_links to qiskit_aqua.egg-info/dependency_links.txt
writing requirements to qiskit_aqua.egg-info/requires.txt
writing top-level names to qiskit_aqua.egg-info/top_level.txt
writing manifest file 'qiskit_aqua.egg-info/SOURCES.txt'
reading manifest file 'qiskit_aqua.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*.py[co]' found anywhere in distribution
warning: no previously-included files matching '.DS_Store' found anywhere in distribution
writing manifest file 'qiskit_aqua.egg-info/SOURCES.txt'
copying qiskit/aqua/VERSION.txt -> build/lib/qiskit/aqua
copying qiskit/chemistry/drivers/psi4d/_template.txt -> build/lib/qiskit/chemistry/drivers/psi4d
copying qiskit/chemistry/drivers/gaussiand/gauopen/LICENSE.txt -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.F -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cp36-win_amd64.pyd -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cp37-win_amd64.pyd -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cp38-win_amd64.pyd -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-36m-darwin.so -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-36m-x86_64-linux-gnu.so -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-37m-darwin.so -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-37m-x86_64-linux-gnu.so -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-38-darwin.so -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
copying qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-38-x86_64-linux-gnu.so -> build/lib/qiskit/chemistry/drivers/gaussiand/gauopen
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/qiskit
creating build/bdist.linux-x86_64/wheel/qiskit/aqua
copying build/lib/qiskit/aqua/VERSION.txt -> build/bdist.linux-x86_64/wheel/qiskit/aqua
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_amplifiers
copying build/lib/qiskit/aqua/algorithms/amplitude_amplifiers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_amplifiers
copying build/lib/qiskit/aqua/algorithms/amplitude_amplifiers/grover.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_amplifiers
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
copying build/lib/qiskit/aqua/algorithms/amplitude_estimators/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
copying build/lib/qiskit/aqua/algorithms/amplitude_estimators/ae.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
copying build/lib/qiskit/aqua/algorithms/amplitude_estimators/ae_algorithm.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
copying build/lib/qiskit/aqua/algorithms/amplitude_estimators/ae_utils.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
copying build/lib/qiskit/aqua/algorithms/amplitude_estimators/iqae.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
copying build/lib/qiskit/aqua/algorithms/amplitude_estimators/mlae.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
copying build/lib/qiskit/aqua/algorithms/amplitude_estimators/q_factory.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
copying build/lib/qiskit/aqua/algorithms/amplitude_estimators/s_0_reflection.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
copying build/lib/qiskit/aqua/algorithms/amplitude_estimators/s_psi_0_reflection.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/amplitude_estimators
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/qsvm
copying build/lib/qiskit/aqua/algorithms/classifiers/qsvm/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/qsvm
copying build/lib/qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_abc.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/qsvm
copying build/lib/qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_binary.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/qsvm
copying build/lib/qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_estimator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/qsvm
copying build/lib/qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_multiclass.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/qsvm
copying build/lib/qiskit/aqua/algorithms/classifiers/qsvm/qsvm.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/qsvm
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm/_rbf_svc_estimator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm/_sklearn_svm_abc.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm/_sklearn_svm_binary.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm/_sklearn_svm_multiclass.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying build/lib/qiskit/aqua/algorithms/classifiers/sklearn_svm/sklearn_svm.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers/sklearn_svm
copying build/lib/qiskit/aqua/algorithms/classifiers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers
copying build/lib/qiskit/aqua/algorithms/classifiers/vqc.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/classifiers
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/distribution_learners
copying build/lib/qiskit/aqua/algorithms/distribution_learners/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/distribution_learners
copying build/lib/qiskit/aqua/algorithms/distribution_learners/qgan.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/distribution_learners
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/education
copying build/lib/qiskit/aqua/algorithms/education/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/education
copying build/lib/qiskit/aqua/algorithms/education/bernstein_vazirani.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/education
copying build/lib/qiskit/aqua/algorithms/education/deutsch_jozsa.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/education
copying build/lib/qiskit/aqua/algorithms/education/eoh.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/education
copying build/lib/qiskit/aqua/algorithms/education/simon.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/education
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/eigen_solvers
copying build/lib/qiskit/aqua/algorithms/eigen_solvers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/eigen_solvers
copying build/lib/qiskit/aqua/algorithms/eigen_solvers/eigen_solver_result.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/eigen_solvers
copying build/lib/qiskit/aqua/algorithms/eigen_solvers/numpy_eigen_solver.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/eigen_solvers
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/factorizers
copying build/lib/qiskit/aqua/algorithms/factorizers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/factorizers
copying build/lib/qiskit/aqua/algorithms/factorizers/shor.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/factorizers
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/linear_solvers
copying build/lib/qiskit/aqua/algorithms/linear_solvers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/linear_solvers
copying build/lib/qiskit/aqua/algorithms/linear_solvers/hhl.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/linear_solvers
copying build/lib/qiskit/aqua/algorithms/linear_solvers/numpy_ls_solver.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/linear_solvers
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex/classical_cplex.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex/simple_cplex.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers/cplex
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa/qaoa.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa/var_form.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/iqpe.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/minimum_eigen_solver.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/numpy_minimum_eigen_solver.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/qpe.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers
copying build/lib/qiskit/aqua/algorithms/minimum_eigen_solvers/vqe.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms/minimum_eigen_solvers
copying build/lib/qiskit/aqua/algorithms/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms
copying build/lib/qiskit/aqua/algorithms/algorithm_result.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms
copying build/lib/qiskit/aqua/algorithms/classical_algorithm.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms
copying build/lib/qiskit/aqua/algorithms/quantum_algorithm.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms
copying build/lib/qiskit/aqua/algorithms/vq_algorithm.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/algorithms
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/boolean_logical_circuits.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/fixed_value_comparator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/fourier_transform_circuits.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/linear_rotation.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/phase_estimation_circuit.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/piecewise_linear_rotation.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/polynomial_rotation.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/statevector_circuit.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
copying build/lib/qiskit/aqua/circuits/weighted_sum_operator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/circuits
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/eigs
copying build/lib/qiskit/aqua/components/eigs/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/eigs
copying build/lib/qiskit/aqua/components/eigs/eigs.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/eigs
copying build/lib/qiskit/aqua/components/eigs/eigs_qpe.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/eigs
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/feature_maps
copying build/lib/qiskit/aqua/components/feature_maps/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/feature_maps
copying build/lib/qiskit/aqua/components/feature_maps/data_mapping.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/feature_maps
copying build/lib/qiskit/aqua/components/feature_maps/feature_map.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/feature_maps
copying build/lib/qiskit/aqua/components/feature_maps/first_order_expansion.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/feature_maps
copying build/lib/qiskit/aqua/components/feature_maps/pauli_expansion.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/feature_maps
copying build/lib/qiskit/aqua/components/feature_maps/pauli_z_expansion.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/feature_maps
copying build/lib/qiskit/aqua/components/feature_maps/raw_feature_vector.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/feature_maps
copying build/lib/qiskit/aqua/components/feature_maps/second_order_expansion.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/feature_maps
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/initial_states
copying build/lib/qiskit/aqua/components/initial_states/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/initial_states
copying build/lib/qiskit/aqua/components/initial_states/custom.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/initial_states
copying build/lib/qiskit/aqua/components/initial_states/initial_state.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/initial_states
copying build/lib/qiskit/aqua/components/initial_states/var_form_based.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/initial_states
copying build/lib/qiskit/aqua/components/initial_states/zero.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/initial_states
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/iqfts
copying build/lib/qiskit/aqua/components/iqfts/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/iqfts
copying build/lib/qiskit/aqua/components/iqfts/approximate.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/iqfts
copying build/lib/qiskit/aqua/components/iqfts/iqft.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/iqfts
copying build/lib/qiskit/aqua/components/iqfts/standard.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/iqfts
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/multiclass_extensions
copying build/lib/qiskit/aqua/components/multiclass_extensions/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/multiclass_extensions
copying build/lib/qiskit/aqua/components/multiclass_extensions/all_pairs.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/multiclass_extensions
copying build/lib/qiskit/aqua/components/multiclass_extensions/error_correcting_code.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/multiclass_extensions
copying build/lib/qiskit/aqua/components/multiclass_extensions/estimator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/multiclass_extensions
copying build/lib/qiskit/aqua/components/multiclass_extensions/multiclass_extension.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/multiclass_extensions
copying build/lib/qiskit/aqua/components/multiclass_extensions/one_against_rest.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/multiclass_extensions
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/neural_networks
copying build/lib/qiskit/aqua/components/neural_networks/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/neural_networks
copying build/lib/qiskit/aqua/components/neural_networks/_pytorch_discriminator_net.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/neural_networks
copying build/lib/qiskit/aqua/components/neural_networks/discriminative_network.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/neural_networks
copying build/lib/qiskit/aqua/components/neural_networks/generative_network.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/neural_networks
copying build/lib/qiskit/aqua/components/neural_networks/numpy_discriminator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/neural_networks
copying build/lib/qiskit/aqua/components/neural_networks/pytorch_discriminator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/neural_networks
copying build/lib/qiskit/aqua/components/neural_networks/quantum_generator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/neural_networks
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers/nlopts
copying build/lib/qiskit/aqua/components/optimizers/nlopts/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers/nlopts
copying build/lib/qiskit/aqua/components/optimizers/nlopts/crs.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers/nlopts
copying build/lib/qiskit/aqua/components/optimizers/nlopts/direct_l.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers/nlopts
copying build/lib/qiskit/aqua/components/optimizers/nlopts/direct_l_rand.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers/nlopts
copying build/lib/qiskit/aqua/components/optimizers/nlopts/esch.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers/nlopts
copying build/lib/qiskit/aqua/components/optimizers/nlopts/isres.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers/nlopts
copying build/lib/qiskit/aqua/components/optimizers/nlopts/nloptimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers/nlopts
copying build/lib/qiskit/aqua/components/optimizers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/adam_amsgrad.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/aqgd.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/cg.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/cobyla.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/gsls.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/l_bfgs_b.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/nelder_mead.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/nft.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/optimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/p_bfgs.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/powell.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/slsqp.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/spsa.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
copying build/lib/qiskit/aqua/components/optimizers/tnc.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/optimizers
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/oracles
copying build/lib/qiskit/aqua/components/oracles/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/oracles
copying build/lib/qiskit/aqua/components/oracles/ast_utils.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/oracles
copying build/lib/qiskit/aqua/components/oracles/custom_circuit_oracle.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/oracles
copying build/lib/qiskit/aqua/components/oracles/logical_expression_oracle.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/oracles
copying build/lib/qiskit/aqua/components/oracles/oracle.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/oracles
copying build/lib/qiskit/aqua/components/oracles/truth_table_oracle.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/oracles
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/qfts
copying build/lib/qiskit/aqua/components/qfts/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/qfts
copying build/lib/qiskit/aqua/components/qfts/approximate.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/qfts
copying build/lib/qiskit/aqua/components/qfts/qft.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/qfts
copying build/lib/qiskit/aqua/components/qfts/standard.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/qfts
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/reciprocals
copying build/lib/qiskit/aqua/components/reciprocals/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/reciprocals
copying build/lib/qiskit/aqua/components/reciprocals/long_division.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/reciprocals
copying build/lib/qiskit/aqua/components/reciprocals/lookup_rotation.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/reciprocals
copying build/lib/qiskit/aqua/components/reciprocals/reciprocal.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/reciprocals
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/bernoulli_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/gaussian_conditional_independence_model.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/log_normal_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/multivariate_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/multivariate_log_normal_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/multivariate_normal_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/multivariate_uniform_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/multivariate_variational_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/normal_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/uncertainty_model.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/uniform_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/univariate_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
copying build/lib/qiskit/aqua/components/uncertainty_models/univariate_variational_distribution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_models
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_problems
copying build/lib/qiskit/aqua/components/uncertainty_problems/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_problems
copying build/lib/qiskit/aqua/components/uncertainty_problems/multivariate_problem.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_problems
copying build/lib/qiskit/aqua/components/uncertainty_problems/uncertainty_problem.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_problems
copying build/lib/qiskit/aqua/components/uncertainty_problems/univariate_piecewise_linear_objective.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_problems
copying build/lib/qiskit/aqua/components/uncertainty_problems/univariate_problem.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/uncertainty_problems
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/components/variational_forms
copying build/lib/qiskit/aqua/components/variational_forms/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/variational_forms
copying build/lib/qiskit/aqua/components/variational_forms/ry.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/variational_forms
copying build/lib/qiskit/aqua/components/variational_forms/ryrz.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/variational_forms
copying build/lib/qiskit/aqua/components/variational_forms/swaprz.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/variational_forms
copying build/lib/qiskit/aqua/components/variational_forms/variational_form.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components/variational_forms
copying build/lib/qiskit/aqua/components/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/components
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/operators
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/converters
copying build/lib/qiskit/aqua/operators/converters/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/converters
copying build/lib/qiskit/aqua/operators/converters/abelian_grouper.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/converters
copying build/lib/qiskit/aqua/operators/converters/circuit_sampler.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/converters
copying build/lib/qiskit/aqua/operators/converters/converter_base.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/converters
copying build/lib/qiskit/aqua/operators/converters/dict_to_circuit_sum.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/converters
copying build/lib/qiskit/aqua/operators/converters/pauli_basis_change.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/converters
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions/trotterizations
copying build/lib/qiskit/aqua/operators/evolutions/trotterizations/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions/trotterizations
copying build/lib/qiskit/aqua/operators/evolutions/trotterizations/qdrift.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions/trotterizations
copying build/lib/qiskit/aqua/operators/evolutions/trotterizations/suzuki.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions/trotterizations
copying build/lib/qiskit/aqua/operators/evolutions/trotterizations/trotter.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions/trotterizations
copying build/lib/qiskit/aqua/operators/evolutions/trotterizations/trotterization_base.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions/trotterizations
copying build/lib/qiskit/aqua/operators/evolutions/trotterizations/trotterization_factory.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions/trotterizations
copying build/lib/qiskit/aqua/operators/evolutions/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions
copying build/lib/qiskit/aqua/operators/evolutions/evolution_base.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions
copying build/lib/qiskit/aqua/operators/evolutions/evolution_factory.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions
copying build/lib/qiskit/aqua/operators/evolutions/evolved_op.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions
copying build/lib/qiskit/aqua/operators/evolutions/matrix_evolution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions
copying build/lib/qiskit/aqua/operators/evolutions/pauli_trotter_evolution.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/evolutions
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/expectations
copying build/lib/qiskit/aqua/operators/expectations/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/expectations
copying build/lib/qiskit/aqua/operators/expectations/aer_pauli_expectation.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/expectations
copying build/lib/qiskit/aqua/operators/expectations/expectation_base.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/expectations
copying build/lib/qiskit/aqua/operators/expectations/expectation_factory.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/expectations
copying build/lib/qiskit/aqua/operators/expectations/matrix_expectation.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/expectations
copying build/lib/qiskit/aqua/operators/expectations/pauli_expectation.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/expectations
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/legacy
copying build/lib/qiskit/aqua/operators/legacy/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/legacy
copying build/lib/qiskit/aqua/operators/legacy/base_operator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/legacy
copying build/lib/qiskit/aqua/operators/legacy/common.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/legacy
copying build/lib/qiskit/aqua/operators/legacy/matrix_operator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/legacy
copying build/lib/qiskit/aqua/operators/legacy/op_converter.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/legacy
copying build/lib/qiskit/aqua/operators/legacy/pauli_graph.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/legacy
copying build/lib/qiskit/aqua/operators/legacy/tpb_grouped_weighted_pauli_operator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/legacy
copying build/lib/qiskit/aqua/operators/legacy/weighted_pauli_operator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/legacy
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/list_ops
copying build/lib/qiskit/aqua/operators/list_ops/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/list_ops
copying build/lib/qiskit/aqua/operators/list_ops/composed_op.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/list_ops
copying build/lib/qiskit/aqua/operators/list_ops/list_op.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/list_ops
copying build/lib/qiskit/aqua/operators/list_ops/summed_op.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/list_ops
copying build/lib/qiskit/aqua/operators/list_ops/tensored_op.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/list_ops
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/primitive_ops
copying build/lib/qiskit/aqua/operators/primitive_ops/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/primitive_ops
copying build/lib/qiskit/aqua/operators/primitive_ops/circuit_op.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/primitive_ops
copying build/lib/qiskit/aqua/operators/primitive_ops/matrix_op.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/primitive_ops
copying build/lib/qiskit/aqua/operators/primitive_ops/pauli_op.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/primitive_ops
copying build/lib/qiskit/aqua/operators/primitive_ops/primitive_op.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/primitive_ops
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/state_fns
copying build/lib/qiskit/aqua/operators/state_fns/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/state_fns
copying build/lib/qiskit/aqua/operators/state_fns/circuit_state_fn.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/state_fns
copying build/lib/qiskit/aqua/operators/state_fns/dict_state_fn.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/state_fns
copying build/lib/qiskit/aqua/operators/state_fns/operator_state_fn.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/state_fns
copying build/lib/qiskit/aqua/operators/state_fns/state_fn.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/state_fns
copying build/lib/qiskit/aqua/operators/state_fns/vector_state_fn.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators/state_fns
copying build/lib/qiskit/aqua/operators/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators
copying build/lib/qiskit/aqua/operators/operator_base.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators
copying build/lib/qiskit/aqua/operators/operator_globals.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/operators
creating build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/arithmetic.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/backend_utils.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/circuit_factory.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/circuit_utils.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/controlled_circuit.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/dataset_helper.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/decimal_to_binary.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/entangler_map.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/measurement_error_mitigation.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/qp_solver.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/random_matrix_generator.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/run_circuits.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/subsystem.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/tensor_product.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/utils/validation.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua/utils
copying build/lib/qiskit/aqua/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua
copying build/lib/qiskit/aqua/_logging.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua
copying build/lib/qiskit/aqua/aqua_error.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua
copying build/lib/qiskit/aqua/aqua_globals.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua
copying build/lib/qiskit/aqua/quantum_instance.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua
copying build/lib/qiskit/aqua/version.py -> build/bdist.linux-x86_64/wheel/qiskit/aqua
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms/eigen_solvers
copying build/lib/qiskit/chemistry/algorithms/eigen_solvers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms/eigen_solvers
copying build/lib/qiskit/chemistry/algorithms/eigen_solvers/q_eom_ee.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms/eigen_solvers
copying build/lib/qiskit/chemistry/algorithms/eigen_solvers/q_eom_vqe.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms/eigen_solvers
copying build/lib/qiskit/chemistry/algorithms/eigen_solvers/q_equation_of_motion.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms/eigen_solvers
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms/minimum_eigen_solvers
copying build/lib/qiskit/chemistry/algorithms/minimum_eigen_solvers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms/minimum_eigen_solvers
copying build/lib/qiskit/chemistry/algorithms/minimum_eigen_solvers/vqe_adapt.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms/minimum_eigen_solvers
copying build/lib/qiskit/chemistry/algorithms/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/algorithms
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/applications
copying build/lib/qiskit/chemistry/applications/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/applications
copying build/lib/qiskit/chemistry/applications/molecular_ground_state_energy.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/applications
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/components
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/components/initial_states
copying build/lib/qiskit/chemistry/components/initial_states/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/components/initial_states
copying build/lib/qiskit/chemistry/components/initial_states/hartree_fock.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/components/initial_states
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/components/variational_forms
copying build/lib/qiskit/chemistry/components/variational_forms/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/components/variational_forms
copying build/lib/qiskit/chemistry/components/variational_forms/uccsd.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/components/variational_forms
copying build/lib/qiskit/chemistry/components/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/components
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/core
copying build/lib/qiskit/chemistry/core/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/core
copying build/lib/qiskit/chemistry/core/chemistry_operator.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/core
copying build/lib/qiskit/chemistry/core/hamiltonian.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/core
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/fcidumpd
copying build/lib/qiskit/chemistry/drivers/fcidumpd/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/fcidumpd
copying build/lib/qiskit/chemistry/drivers/fcidumpd/dumper.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/fcidumpd
copying build/lib/qiskit/chemistry/drivers/fcidumpd/fcidumpdriver.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/fcidumpd
copying build/lib/qiskit/chemistry/drivers/fcidumpd/parser.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/fcidumpd
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-38-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-38-darwin.so -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-37m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-37m-darwin.so -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-36m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-36m-darwin.so -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cp38-win_amd64.pyd -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cp37-win_amd64.pyd -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cp36-win_amd64.pyd -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.F -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/LICENSE.txt -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/QCMatEl.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/QCOpMat.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/gauopen/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand/gauopen
copying build/lib/qiskit/chemistry/drivers/gaussiand/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand
copying build/lib/qiskit/chemistry/drivers/gaussiand/gaussiandriver.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/gaussiand
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/hdf5d
copying build/lib/qiskit/chemistry/drivers/hdf5d/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/hdf5d
copying build/lib/qiskit/chemistry/drivers/hdf5d/hdf5driver.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/hdf5d
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/psi4d
copying build/lib/qiskit/chemistry/drivers/psi4d/_template.txt -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/psi4d
copying build/lib/qiskit/chemistry/drivers/psi4d/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/psi4d
copying build/lib/qiskit/chemistry/drivers/psi4d/psi4driver.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/psi4d
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/pyquanted
copying build/lib/qiskit/chemistry/drivers/pyquanted/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/pyquanted
copying build/lib/qiskit/chemistry/drivers/pyquanted/integrals.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/pyquanted
copying build/lib/qiskit/chemistry/drivers/pyquanted/pyquantedriver.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/pyquanted
creating build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/pyscfd
copying build/lib/qiskit/chemistry/drivers/pyscfd/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/pyscfd
copying build/lib/qiskit/chemistry/drivers/pyscfd/integrals.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/pyscfd
copying build/lib/qiskit/chemistry/drivers/pyscfd/pyscfdriver.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers/pyscfd
copying build/lib/qiskit/chemistry/drivers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers
copying build/lib/qiskit/chemistry/drivers/_basedriver.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry/drivers
copying build/lib/qiskit/chemistry/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry
copying build/lib/qiskit/chemistry/_logging.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry
copying build/lib/qiskit/chemistry/bksf.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry
copying build/lib/qiskit/chemistry/fermionic_operator.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry
copying build/lib/qiskit/chemistry/mp2info.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry
copying build/lib/qiskit/chemistry/particle_hole.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry
copying build/lib/qiskit/chemistry/qiskit_chemistry_error.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry
copying build/lib/qiskit/chemistry/qmolecule.py -> build/bdist.linux-x86_64/wheel/qiskit/chemistry
creating build/bdist.linux-x86_64/wheel/qiskit/finance
creating build/bdist.linux-x86_64/wheel/qiskit/finance/applications
creating build/bdist.linux-x86_64/wheel/qiskit/finance/applications/ising
copying build/lib/qiskit/finance/applications/ising/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/applications/ising
copying build/lib/qiskit/finance/applications/ising/portfolio.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/applications/ising
copying build/lib/qiskit/finance/applications/ising/portfolio_diversification.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/applications/ising
copying build/lib/qiskit/finance/applications/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/applications
creating build/bdist.linux-x86_64/wheel/qiskit/finance/components
creating build/bdist.linux-x86_64/wheel/qiskit/finance/components/uncertainty_problems
copying build/lib/qiskit/finance/components/uncertainty_problems/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/components/uncertainty_problems
copying build/lib/qiskit/finance/components/uncertainty_problems/european_call_delta.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/components/uncertainty_problems
copying build/lib/qiskit/finance/components/uncertainty_problems/european_call_expected_value.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/components/uncertainty_problems
copying build/lib/qiskit/finance/components/uncertainty_problems/fixed_income_expected_value.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/components/uncertainty_problems
copying build/lib/qiskit/finance/components/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/components
creating build/bdist.linux-x86_64/wheel/qiskit/finance/data_providers
copying build/lib/qiskit/finance/data_providers/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/data_providers
copying build/lib/qiskit/finance/data_providers/_base_data_provider.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/data_providers
copying build/lib/qiskit/finance/data_providers/data_on_demand_provider.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/data_providers
copying build/lib/qiskit/finance/data_providers/exchange_data_provider.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/data_providers
copying build/lib/qiskit/finance/data_providers/random_data_provider.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/data_providers
copying build/lib/qiskit/finance/data_providers/wikipedia_data_provider.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/data_providers
copying build/lib/qiskit/finance/data_providers/yahoo_data_provider.py -> build/bdist.linux-x86_64/wheel/qiskit/finance/data_providers
copying build/lib/qiskit/finance/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/finance
copying build/lib/qiskit/finance/_logging.py -> build/bdist.linux-x86_64/wheel/qiskit/finance
copying build/lib/qiskit/finance/exceptions.py -> build/bdist.linux-x86_64/wheel/qiskit/finance
creating build/bdist.linux-x86_64/wheel/qiskit/ml
creating build/bdist.linux-x86_64/wheel/qiskit/ml/datasets
copying build/lib/qiskit/ml/datasets/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/ml/datasets
copying build/lib/qiskit/ml/datasets/ad_hoc.py -> build/bdist.linux-x86_64/wheel/qiskit/ml/datasets
copying build/lib/qiskit/ml/datasets/breast_cancer.py -> build/bdist.linux-x86_64/wheel/qiskit/ml/datasets
copying build/lib/qiskit/ml/datasets/digits.py -> build/bdist.linux-x86_64/wheel/qiskit/ml/datasets
copying build/lib/qiskit/ml/datasets/gaussian.py -> build/bdist.linux-x86_64/wheel/qiskit/ml/datasets
copying build/lib/qiskit/ml/datasets/iris.py -> build/bdist.linux-x86_64/wheel/qiskit/ml/datasets
copying build/lib/qiskit/ml/datasets/wine.py -> build/bdist.linux-x86_64/wheel/qiskit/ml/datasets
copying build/lib/qiskit/ml/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/ml
copying build/lib/qiskit/ml/_logging.py -> build/bdist.linux-x86_64/wheel/qiskit/ml
creating build/bdist.linux-x86_64/wheel/qiskit/optimization
creating build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/admm_optimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/cobyla_optimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/cplex_optimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/grover_optimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/minimum_eigen_optimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/multistart_optimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/optimization_algorithm.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/recursive_minimum_eigen_optimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
copying build/lib/qiskit/optimization/algorithms/slsqp_optimizer.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/algorithms
creating build/bdist.linux-x86_64/wheel/qiskit/optimization/applications
creating build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/clique.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/common.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/docplex.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/exact_cover.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/graph_partition.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/knapsack.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/max_cut.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/partition.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/set_packing.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/stable_set.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/tsp.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/vehicle_routing.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/ising/vertex_cover.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications/ising
copying build/lib/qiskit/optimization/applications/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/applications
creating build/bdist.linux-x86_64/wheel/qiskit/optimization/converters
copying build/lib/qiskit/optimization/converters/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/converters
copying build/lib/qiskit/optimization/converters/inequality_to_equality.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/converters
copying build/lib/qiskit/optimization/converters/integer_to_binary.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/converters
copying build/lib/qiskit/optimization/converters/ising_to_quadratic_program.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/converters
copying build/lib/qiskit/optimization/converters/linear_equality_to_penalty.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/converters
copying build/lib/qiskit/optimization/converters/quadratic_program_converter.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/converters
copying build/lib/qiskit/optimization/converters/quadratic_program_to_ising.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/converters
copying build/lib/qiskit/optimization/converters/quadratic_program_to_qubo.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/converters
creating build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/constraint.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/linear_constraint.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/linear_expression.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/quadratic_constraint.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/quadratic_expression.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/quadratic_objective.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/quadratic_program.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/quadratic_program_element.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/problems/variable.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization/problems
copying build/lib/qiskit/optimization/__init__.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization
copying build/lib/qiskit/optimization/_logging.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization
copying build/lib/qiskit/optimization/exceptions.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization
copying build/lib/qiskit/optimization/infinity.py -> build/bdist.linux-x86_64/wheel/qiskit/optimization
creating build/bdist.linux-x86_64/wheel/docs
copying build/lib/docs/conf.py -> build/bdist.linux-x86_64/wheel/docs
creating build/bdist.linux-x86_64/wheel/tools
copying build/lib/tools/check_copyright_year.py -> build/bdist.linux-x86_64/wheel/tools
copying build/lib/tools/extract_deprecation.py -> build/bdist.linux-x86_64/wheel/tools
running install_egg_info
Copying qiskit_aqua.egg-info to build/bdist.linux-x86_64/wheel/qiskit_aqua-0.7.5-py3.7.egg-info
running install_scripts
adding license file "LICENSE.txt" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/qiskit_aqua-0.7.5.dist-info/WHEEL
creating 'dist/qiskit_aqua-0.7.5-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'docs/conf.py'
adding 'qiskit/aqua/VERSION.txt'
adding 'qiskit/aqua/__init__.py'
adding 'qiskit/aqua/_logging.py'
adding 'qiskit/aqua/aqua_error.py'
adding 'qiskit/aqua/aqua_globals.py'
adding 'qiskit/aqua/quantum_instance.py'
adding 'qiskit/aqua/version.py'
adding 'qiskit/aqua/algorithms/__init__.py'
adding 'qiskit/aqua/algorithms/algorithm_result.py'
adding 'qiskit/aqua/algorithms/classical_algorithm.py'
adding 'qiskit/aqua/algorithms/quantum_algorithm.py'
adding 'qiskit/aqua/algorithms/vq_algorithm.py'
adding 'qiskit/aqua/algorithms/amplitude_amplifiers/__init__.py'
adding 'qiskit/aqua/algorithms/amplitude_amplifiers/grover.py'
adding 'qiskit/aqua/algorithms/amplitude_estimators/__init__.py'
adding 'qiskit/aqua/algorithms/amplitude_estimators/ae.py'
adding 'qiskit/aqua/algorithms/amplitude_estimators/ae_algorithm.py'
adding 'qiskit/aqua/algorithms/amplitude_estimators/ae_utils.py'
adding 'qiskit/aqua/algorithms/amplitude_estimators/iqae.py'
adding 'qiskit/aqua/algorithms/amplitude_estimators/mlae.py'
adding 'qiskit/aqua/algorithms/amplitude_estimators/q_factory.py'
adding 'qiskit/aqua/algorithms/amplitude_estimators/s_0_reflection.py'
adding 'qiskit/aqua/algorithms/amplitude_estimators/s_psi_0_reflection.py'
adding 'qiskit/aqua/algorithms/classifiers/__init__.py'
adding 'qiskit/aqua/algorithms/classifiers/vqc.py'
adding 'qiskit/aqua/algorithms/classifiers/qsvm/__init__.py'
adding 'qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_abc.py'
adding 'qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_binary.py'
adding 'qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_estimator.py'
adding 'qiskit/aqua/algorithms/classifiers/qsvm/_qsvm_multiclass.py'
adding 'qiskit/aqua/algorithms/classifiers/qsvm/qsvm.py'
adding 'qiskit/aqua/algorithms/classifiers/sklearn_svm/__init__.py'
adding 'qiskit/aqua/algorithms/classifiers/sklearn_svm/_rbf_svc_estimator.py'
adding 'qiskit/aqua/algorithms/classifiers/sklearn_svm/_sklearn_svm_abc.py'
adding 'qiskit/aqua/algorithms/classifiers/sklearn_svm/_sklearn_svm_binary.py'
adding 'qiskit/aqua/algorithms/classifiers/sklearn_svm/_sklearn_svm_multiclass.py'
adding 'qiskit/aqua/algorithms/classifiers/sklearn_svm/sklearn_svm.py'
adding 'qiskit/aqua/algorithms/distribution_learners/__init__.py'
adding 'qiskit/aqua/algorithms/distribution_learners/qgan.py'
adding 'qiskit/aqua/algorithms/education/__init__.py'
adding 'qiskit/aqua/algorithms/education/bernstein_vazirani.py'
adding 'qiskit/aqua/algorithms/education/deutsch_jozsa.py'
adding 'qiskit/aqua/algorithms/education/eoh.py'
adding 'qiskit/aqua/algorithms/education/simon.py'
adding 'qiskit/aqua/algorithms/eigen_solvers/__init__.py'
adding 'qiskit/aqua/algorithms/eigen_solvers/eigen_solver_result.py'
adding 'qiskit/aqua/algorithms/eigen_solvers/numpy_eigen_solver.py'
adding 'qiskit/aqua/algorithms/factorizers/__init__.py'
adding 'qiskit/aqua/algorithms/factorizers/shor.py'
adding 'qiskit/aqua/algorithms/linear_solvers/__init__.py'
adding 'qiskit/aqua/algorithms/linear_solvers/hhl.py'
adding 'qiskit/aqua/algorithms/linear_solvers/numpy_ls_solver.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/__init__.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/iqpe.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/minimum_eigen_solver.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/numpy_minimum_eigen_solver.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/qpe.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/vqe.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/cplex/__init__.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/cplex/classical_cplex.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/cplex/simple_cplex.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa/__init__.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa/qaoa.py'
adding 'qiskit/aqua/algorithms/minimum_eigen_solvers/qaoa/var_form.py'
adding 'qiskit/aqua/circuits/__init__.py'
adding 'qiskit/aqua/circuits/boolean_logical_circuits.py'
adding 'qiskit/aqua/circuits/fixed_value_comparator.py'
adding 'qiskit/aqua/circuits/fourier_transform_circuits.py'
adding 'qiskit/aqua/circuits/linear_rotation.py'
adding 'qiskit/aqua/circuits/phase_estimation_circuit.py'
adding 'qiskit/aqua/circuits/piecewise_linear_rotation.py'
adding 'qiskit/aqua/circuits/polynomial_rotation.py'
adding 'qiskit/aqua/circuits/statevector_circuit.py'
adding 'qiskit/aqua/circuits/weighted_sum_operator.py'
adding 'qiskit/aqua/components/__init__.py'
adding 'qiskit/aqua/components/eigs/__init__.py'
adding 'qiskit/aqua/components/eigs/eigs.py'
adding 'qiskit/aqua/components/eigs/eigs_qpe.py'
adding 'qiskit/aqua/components/feature_maps/__init__.py'
adding 'qiskit/aqua/components/feature_maps/data_mapping.py'
adding 'qiskit/aqua/components/feature_maps/feature_map.py'
adding 'qiskit/aqua/components/feature_maps/first_order_expansion.py'
adding 'qiskit/aqua/components/feature_maps/pauli_expansion.py'
adding 'qiskit/aqua/components/feature_maps/pauli_z_expansion.py'
adding 'qiskit/aqua/components/feature_maps/raw_feature_vector.py'
adding 'qiskit/aqua/components/feature_maps/second_order_expansion.py'
adding 'qiskit/aqua/components/initial_states/__init__.py'
adding 'qiskit/aqua/components/initial_states/custom.py'
adding 'qiskit/aqua/components/initial_states/initial_state.py'
adding 'qiskit/aqua/components/initial_states/var_form_based.py'
adding 'qiskit/aqua/components/initial_states/zero.py'
adding 'qiskit/aqua/components/iqfts/__init__.py'
adding 'qiskit/aqua/components/iqfts/approximate.py'
adding 'qiskit/aqua/components/iqfts/iqft.py'
adding 'qiskit/aqua/components/iqfts/standard.py'
adding 'qiskit/aqua/components/multiclass_extensions/__init__.py'
adding 'qiskit/aqua/components/multiclass_extensions/all_pairs.py'
adding 'qiskit/aqua/components/multiclass_extensions/error_correcting_code.py'
adding 'qiskit/aqua/components/multiclass_extensions/estimator.py'
adding 'qiskit/aqua/components/multiclass_extensions/multiclass_extension.py'
adding 'qiskit/aqua/components/multiclass_extensions/one_against_rest.py'
adding 'qiskit/aqua/components/neural_networks/__init__.py'
adding 'qiskit/aqua/components/neural_networks/_pytorch_discriminator_net.py'
adding 'qiskit/aqua/components/neural_networks/discriminative_network.py'
adding 'qiskit/aqua/components/neural_networks/generative_network.py'
adding 'qiskit/aqua/components/neural_networks/numpy_discriminator.py'
adding 'qiskit/aqua/components/neural_networks/pytorch_discriminator.py'
adding 'qiskit/aqua/components/neural_networks/quantum_generator.py'
adding 'qiskit/aqua/components/optimizers/__init__.py'
adding 'qiskit/aqua/components/optimizers/adam_amsgrad.py'
adding 'qiskit/aqua/components/optimizers/aqgd.py'
adding 'qiskit/aqua/components/optimizers/cg.py'
adding 'qiskit/aqua/components/optimizers/cobyla.py'
adding 'qiskit/aqua/components/optimizers/gsls.py'
adding 'qiskit/aqua/components/optimizers/l_bfgs_b.py'
adding 'qiskit/aqua/components/optimizers/nelder_mead.py'
adding 'qiskit/aqua/components/optimizers/nft.py'
adding 'qiskit/aqua/components/optimizers/optimizer.py'
adding 'qiskit/aqua/components/optimizers/p_bfgs.py'
adding 'qiskit/aqua/components/optimizers/powell.py'
adding 'qiskit/aqua/components/optimizers/slsqp.py'
adding 'qiskit/aqua/components/optimizers/spsa.py'
adding 'qiskit/aqua/components/optimizers/tnc.py'
adding 'qiskit/aqua/components/optimizers/nlopts/__init__.py'
adding 'qiskit/aqua/components/optimizers/nlopts/crs.py'
adding 'qiskit/aqua/components/optimizers/nlopts/direct_l.py'
adding 'qiskit/aqua/components/optimizers/nlopts/direct_l_rand.py'
adding 'qiskit/aqua/components/optimizers/nlopts/esch.py'
adding 'qiskit/aqua/components/optimizers/nlopts/isres.py'
adding 'qiskit/aqua/components/optimizers/nlopts/nloptimizer.py'
adding 'qiskit/aqua/components/oracles/__init__.py'
adding 'qiskit/aqua/components/oracles/ast_utils.py'
adding 'qiskit/aqua/components/oracles/custom_circuit_oracle.py'
adding 'qiskit/aqua/components/oracles/logical_expression_oracle.py'
adding 'qiskit/aqua/components/oracles/oracle.py'
adding 'qiskit/aqua/components/oracles/truth_table_oracle.py'
adding 'qiskit/aqua/components/qfts/__init__.py'
adding 'qiskit/aqua/components/qfts/approximate.py'
adding 'qiskit/aqua/components/qfts/qft.py'
adding 'qiskit/aqua/components/qfts/standard.py'
adding 'qiskit/aqua/components/reciprocals/__init__.py'
adding 'qiskit/aqua/components/reciprocals/long_division.py'
adding 'qiskit/aqua/components/reciprocals/lookup_rotation.py'
adding 'qiskit/aqua/components/reciprocals/reciprocal.py'
adding 'qiskit/aqua/components/uncertainty_models/__init__.py'
adding 'qiskit/aqua/components/uncertainty_models/bernoulli_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/gaussian_conditional_independence_model.py'
adding 'qiskit/aqua/components/uncertainty_models/log_normal_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/multivariate_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/multivariate_log_normal_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/multivariate_normal_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/multivariate_uniform_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/multivariate_variational_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/normal_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/uncertainty_model.py'
adding 'qiskit/aqua/components/uncertainty_models/uniform_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/univariate_distribution.py'
adding 'qiskit/aqua/components/uncertainty_models/univariate_variational_distribution.py'
adding 'qiskit/aqua/components/uncertainty_problems/__init__.py'
adding 'qiskit/aqua/components/uncertainty_problems/multivariate_problem.py'
adding 'qiskit/aqua/components/uncertainty_problems/uncertainty_problem.py'
adding 'qiskit/aqua/components/uncertainty_problems/univariate_piecewise_linear_objective.py'
adding 'qiskit/aqua/components/uncertainty_problems/univariate_problem.py'
adding 'qiskit/aqua/components/variational_forms/__init__.py'
adding 'qiskit/aqua/components/variational_forms/ry.py'
adding 'qiskit/aqua/components/variational_forms/ryrz.py'
adding 'qiskit/aqua/components/variational_forms/swaprz.py'
adding 'qiskit/aqua/components/variational_forms/variational_form.py'
adding 'qiskit/aqua/operators/__init__.py'
adding 'qiskit/aqua/operators/operator_base.py'
adding 'qiskit/aqua/operators/operator_globals.py'
adding 'qiskit/aqua/operators/converters/__init__.py'
adding 'qiskit/aqua/operators/converters/abelian_grouper.py'
adding 'qiskit/aqua/operators/converters/circuit_sampler.py'
adding 'qiskit/aqua/operators/converters/converter_base.py'
adding 'qiskit/aqua/operators/converters/dict_to_circuit_sum.py'
adding 'qiskit/aqua/operators/converters/pauli_basis_change.py'
adding 'qiskit/aqua/operators/evolutions/__init__.py'
adding 'qiskit/aqua/operators/evolutions/evolution_base.py'
adding 'qiskit/aqua/operators/evolutions/evolution_factory.py'
adding 'qiskit/aqua/operators/evolutions/evolved_op.py'
adding 'qiskit/aqua/operators/evolutions/matrix_evolution.py'
adding 'qiskit/aqua/operators/evolutions/pauli_trotter_evolution.py'
adding 'qiskit/aqua/operators/evolutions/trotterizations/__init__.py'
adding 'qiskit/aqua/operators/evolutions/trotterizations/qdrift.py'
adding 'qiskit/aqua/operators/evolutions/trotterizations/suzuki.py'
adding 'qiskit/aqua/operators/evolutions/trotterizations/trotter.py'
adding 'qiskit/aqua/operators/evolutions/trotterizations/trotterization_base.py'
adding 'qiskit/aqua/operators/evolutions/trotterizations/trotterization_factory.py'
adding 'qiskit/aqua/operators/expectations/__init__.py'
adding 'qiskit/aqua/operators/expectations/aer_pauli_expectation.py'
adding 'qiskit/aqua/operators/expectations/expectation_base.py'
adding 'qiskit/aqua/operators/expectations/expectation_factory.py'
adding 'qiskit/aqua/operators/expectations/matrix_expectation.py'
adding 'qiskit/aqua/operators/expectations/pauli_expectation.py'
adding 'qiskit/aqua/operators/legacy/__init__.py'
adding 'qiskit/aqua/operators/legacy/base_operator.py'
adding 'qiskit/aqua/operators/legacy/common.py'
adding 'qiskit/aqua/operators/legacy/matrix_operator.py'
adding 'qiskit/aqua/operators/legacy/op_converter.py'
adding 'qiskit/aqua/operators/legacy/pauli_graph.py'
adding 'qiskit/aqua/operators/legacy/tpb_grouped_weighted_pauli_operator.py'
adding 'qiskit/aqua/operators/legacy/weighted_pauli_operator.py'
adding 'qiskit/aqua/operators/list_ops/__init__.py'
adding 'qiskit/aqua/operators/list_ops/composed_op.py'
adding 'qiskit/aqua/operators/list_ops/list_op.py'
adding 'qiskit/aqua/operators/list_ops/summed_op.py'
adding 'qiskit/aqua/operators/list_ops/tensored_op.py'
adding 'qiskit/aqua/operators/primitive_ops/__init__.py'
adding 'qiskit/aqua/operators/primitive_ops/circuit_op.py'
adding 'qiskit/aqua/operators/primitive_ops/matrix_op.py'
adding 'qiskit/aqua/operators/primitive_ops/pauli_op.py'
adding 'qiskit/aqua/operators/primitive_ops/primitive_op.py'
adding 'qiskit/aqua/operators/state_fns/__init__.py'
adding 'qiskit/aqua/operators/state_fns/circuit_state_fn.py'
adding 'qiskit/aqua/operators/state_fns/dict_state_fn.py'
adding 'qiskit/aqua/operators/state_fns/operator_state_fn.py'
adding 'qiskit/aqua/operators/state_fns/state_fn.py'
adding 'qiskit/aqua/operators/state_fns/vector_state_fn.py'
adding 'qiskit/aqua/utils/__init__.py'
adding 'qiskit/aqua/utils/arithmetic.py'
adding 'qiskit/aqua/utils/backend_utils.py'
adding 'qiskit/aqua/utils/circuit_factory.py'
adding 'qiskit/aqua/utils/circuit_utils.py'
adding 'qiskit/aqua/utils/controlled_circuit.py'
adding 'qiskit/aqua/utils/dataset_helper.py'
adding 'qiskit/aqua/utils/decimal_to_binary.py'
adding 'qiskit/aqua/utils/entangler_map.py'
adding 'qiskit/aqua/utils/measurement_error_mitigation.py'
adding 'qiskit/aqua/utils/qp_solver.py'
adding 'qiskit/aqua/utils/random_matrix_generator.py'
adding 'qiskit/aqua/utils/run_circuits.py'
adding 'qiskit/aqua/utils/subsystem.py'
adding 'qiskit/aqua/utils/tensor_product.py'
adding 'qiskit/aqua/utils/validation.py'
adding 'qiskit/chemistry/__init__.py'
adding 'qiskit/chemistry/_logging.py'
adding 'qiskit/chemistry/bksf.py'
adding 'qiskit/chemistry/fermionic_operator.py'
adding 'qiskit/chemistry/mp2info.py'
adding 'qiskit/chemistry/particle_hole.py'
adding 'qiskit/chemistry/qiskit_chemistry_error.py'
adding 'qiskit/chemistry/qmolecule.py'
adding 'qiskit/chemistry/algorithms/__init__.py'
adding 'qiskit/chemistry/algorithms/eigen_solvers/__init__.py'
adding 'qiskit/chemistry/algorithms/eigen_solvers/q_eom_ee.py'
adding 'qiskit/chemistry/algorithms/eigen_solvers/q_eom_vqe.py'
adding 'qiskit/chemistry/algorithms/eigen_solvers/q_equation_of_motion.py'
adding 'qiskit/chemistry/algorithms/minimum_eigen_solvers/__init__.py'
adding 'qiskit/chemistry/algorithms/minimum_eigen_solvers/vqe_adapt.py'
adding 'qiskit/chemistry/applications/__init__.py'
adding 'qiskit/chemistry/applications/molecular_ground_state_energy.py'
adding 'qiskit/chemistry/components/__init__.py'
adding 'qiskit/chemistry/components/initial_states/__init__.py'
adding 'qiskit/chemistry/components/initial_states/hartree_fock.py'
adding 'qiskit/chemistry/components/variational_forms/__init__.py'
adding 'qiskit/chemistry/components/variational_forms/uccsd.py'
adding 'qiskit/chemistry/core/__init__.py'
adding 'qiskit/chemistry/core/chemistry_operator.py'
adding 'qiskit/chemistry/core/hamiltonian.py'
adding 'qiskit/chemistry/drivers/__init__.py'
adding 'qiskit/chemistry/drivers/_basedriver.py'
adding 'qiskit/chemistry/drivers/fcidumpd/__init__.py'
adding 'qiskit/chemistry/drivers/fcidumpd/dumper.py'
adding 'qiskit/chemistry/drivers/fcidumpd/fcidumpdriver.py'
adding 'qiskit/chemistry/drivers/fcidumpd/parser.py'
adding 'qiskit/chemistry/drivers/gaussiand/__init__.py'
adding 'qiskit/chemistry/drivers/gaussiand/gaussiandriver.py'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/LICENSE.txt'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/QCMatEl.py'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/QCOpMat.py'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/__init__.py'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.F'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cp36-win_amd64.pyd'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cp37-win_amd64.pyd'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cp38-win_amd64.pyd'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-36m-darwin.so'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-36m-x86_64-linux-gnu.so'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-37m-darwin.so'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-37m-x86_64-linux-gnu.so'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-38-darwin.so'
adding 'qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-38-x86_64-linux-gnu.so'
adding 'qiskit/chemistry/drivers/hdf5d/__init__.py'
adding 'qiskit/chemistry/drivers/hdf5d/hdf5driver.py'
adding 'qiskit/chemistry/drivers/psi4d/__init__.py'
adding 'qiskit/chemistry/drivers/psi4d/_template.txt'
adding 'qiskit/chemistry/drivers/psi4d/psi4driver.py'
adding 'qiskit/chemistry/drivers/pyquanted/__init__.py'
adding 'qiskit/chemistry/drivers/pyquanted/integrals.py'
adding 'qiskit/chemistry/drivers/pyquanted/pyquantedriver.py'
adding 'qiskit/chemistry/drivers/pyscfd/__init__.py'
adding 'qiskit/chemistry/drivers/pyscfd/integrals.py'
adding 'qiskit/chemistry/drivers/pyscfd/pyscfdriver.py'
adding 'qiskit/finance/__init__.py'
adding 'qiskit/finance/_logging.py'
adding 'qiskit/finance/exceptions.py'
adding 'qiskit/finance/applications/__init__.py'
adding 'qiskit/finance/applications/ising/__init__.py'
adding 'qiskit/finance/applications/ising/portfolio.py'
adding 'qiskit/finance/applications/ising/portfolio_diversification.py'
adding 'qiskit/finance/components/__init__.py'
adding 'qiskit/finance/components/uncertainty_problems/__init__.py'
adding 'qiskit/finance/components/uncertainty_problems/european_call_delta.py'
adding 'qiskit/finance/components/uncertainty_problems/european_call_expected_value.py'
adding 'qiskit/finance/components/uncertainty_problems/fixed_income_expected_value.py'
adding 'qiskit/finance/data_providers/__init__.py'
adding 'qiskit/finance/data_providers/_base_data_provider.py'
adding 'qiskit/finance/data_providers/data_on_demand_provider.py'
adding 'qiskit/finance/data_providers/exchange_data_provider.py'
adding 'qiskit/finance/data_providers/random_data_provider.py'
adding 'qiskit/finance/data_providers/wikipedia_data_provider.py'
adding 'qiskit/finance/data_providers/yahoo_data_provider.py'
adding 'qiskit/ml/__init__.py'
adding 'qiskit/ml/_logging.py'
adding 'qiskit/ml/datasets/__init__.py'
adding 'qiskit/ml/datasets/ad_hoc.py'
adding 'qiskit/ml/datasets/breast_cancer.py'
adding 'qiskit/ml/datasets/digits.py'
adding 'qiskit/ml/datasets/gaussian.py'
adding 'qiskit/ml/datasets/iris.py'
adding 'qiskit/ml/datasets/wine.py'
adding 'qiskit/optimization/__init__.py'
adding 'qiskit/optimization/_logging.py'
adding 'qiskit/optimization/exceptions.py'
adding 'qiskit/optimization/infinity.py'
adding 'qiskit/optimization/algorithms/__init__.py'
adding 'qiskit/optimization/algorithms/admm_optimizer.py'
adding 'qiskit/optimization/algorithms/cobyla_optimizer.py'
adding 'qiskit/optimization/algorithms/cplex_optimizer.py'
adding 'qiskit/optimization/algorithms/grover_optimizer.py'
adding 'qiskit/optimization/algorithms/minimum_eigen_optimizer.py'
adding 'qiskit/optimization/algorithms/multistart_optimizer.py'
adding 'qiskit/optimization/algorithms/optimization_algorithm.py'
adding 'qiskit/optimization/algorithms/recursive_minimum_eigen_optimizer.py'
adding 'qiskit/optimization/algorithms/slsqp_optimizer.py'
adding 'qiskit/optimization/applications/__init__.py'
adding 'qiskit/optimization/applications/ising/__init__.py'
adding 'qiskit/optimization/applications/ising/clique.py'
adding 'qiskit/optimization/applications/ising/common.py'
adding 'qiskit/optimization/applications/ising/docplex.py'
adding 'qiskit/optimization/applications/ising/exact_cover.py'
adding 'qiskit/optimization/applications/ising/graph_partition.py'
adding 'qiskit/optimization/applications/ising/knapsack.py'
adding 'qiskit/optimization/applications/ising/max_cut.py'
adding 'qiskit/optimization/applications/ising/partition.py'
adding 'qiskit/optimization/applications/ising/set_packing.py'
adding 'qiskit/optimization/applications/ising/stable_set.py'
adding 'qiskit/optimization/applications/ising/tsp.py'
adding 'qiskit/optimization/applications/ising/vehicle_routing.py'
adding 'qiskit/optimization/applications/ising/vertex_cover.py'
adding 'qiskit/optimization/converters/__init__.py'
adding 'qiskit/optimization/converters/inequality_to_equality.py'
adding 'qiskit/optimization/converters/integer_to_binary.py'
adding 'qiskit/optimization/converters/ising_to_quadratic_program.py'
adding 'qiskit/optimization/converters/linear_equality_to_penalty.py'
adding 'qiskit/optimization/converters/quadratic_program_converter.py'
adding 'qiskit/optimization/converters/quadratic_program_to_ising.py'
adding 'qiskit/optimization/converters/quadratic_program_to_qubo.py'
adding 'qiskit/optimization/problems/__init__.py'
adding 'qiskit/optimization/problems/constraint.py'
adding 'qiskit/optimization/problems/linear_constraint.py'
adding 'qiskit/optimization/problems/linear_expression.py'
adding 'qiskit/optimization/problems/quadratic_constraint.py'
adding 'qiskit/optimization/problems/quadratic_expression.py'
adding 'qiskit/optimization/problems/quadratic_objective.py'
adding 'qiskit/optimization/problems/quadratic_program.py'
adding 'qiskit/optimization/problems/quadratic_program_element.py'
adding 'qiskit/optimization/problems/variable.py'
adding 'tools/check_copyright_year.py'
adding 'tools/extract_deprecation.py'
adding 'qiskit_aqua-0.7.5.dist-info/LICENSE.txt'
adding 'qiskit_aqua-0.7.5.dist-info/METADATA'
adding 'qiskit_aqua-0.7.5.dist-info/WHEEL'
adding 'qiskit_aqua-0.7.5.dist-info/top_level.txt'
adding 'qiskit_aqua-0.7.5.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
[33mDEPRECATION: The -b/--build/--build-dir/--build-directory option is deprecated. pip 20.3 will remove support for this functionality. A possible replacement is use the TMPDIR/TEMP/TMP environment variable, possibly combined with --no-clean. You can find discussion regarding this at https://github.com/pypa/pip/issues/8333.[0m
Processing ./qiskit_aqua-0.7.5-py3-none-any.whl
Requirement already satisfied: qiskit-terra>=0.15.0 in /nix/store/51zfy36ihw8jxgxql3nch2hrldp1lamw-python3.7-qiskit-terra-0.15.1/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (0.15.1)
Requirement already satisfied: dlx in /nix/store/qyyw7v1z685hcff432dvhnr34rfv9c2c-python3.7-dlx-1.0.4/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (1.0.4)
Requirement already satisfied: networkx>=2.2 in /nix/store/9kl0dpzxy07q45c0bbw2qlbqvncwdq43-python3.7-networkx-2.4/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (2.4)
Requirement already satisfied: fastdtw in /nix/store/sink41ijiw0fl0cy16mhbyl7qdlk4w1l-python3.7-fastdtw-0.3.4/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (0.3.4)
Requirement already satisfied: docplex in /nix/store/nwcayzacwgz3wnm94zc0nm2y64v67vxz-python3.7-docplex-2.16.196/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (2.16.196)
Requirement already satisfied: sympy>=1.3 in /nix/store/vx8ynqbgj0glkyxyld9xdv2zzqnzi98p-python3.7-sympy-1.6.2/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (1.6.2)
Requirement already satisfied: h5py in /nix/store/7nxd17s8jy99b6idjwfadz40ik2r9j7w-python3.7-h5py-2.10.0/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (2.10.0)
Requirement already satisfied: pandas in /nix/store/43sh0d64v507ar8r5i14ny1q745mw12m-python3.7-pandas-1.1.4/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (1.1.4)
Requirement already satisfied: qiskit-ignis>=0.4.0 in /nix/store/xjabmvb1mw40w74gn6gh9xbxl0gqh0wx-python3.7-qiskit-ignis-0.4.0/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (0.4.0)
Requirement already satisfied: numpy>=1.17 in /nix/store/8jm8fxrammv0n3fln5d0k6bs6pp4zda2-python3.7-numpy-1.19.4/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (1.19.4)
Requirement already satisfied: psutil>=5 in /nix/store/ahnzxl3pqq7ciif3ikz92v7j97pxp2kr-python3.7-psutil-5.7.3/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (5.7.3)
Requirement already satisfied: quandl in /nix/store/k8l1067l69zgllpjb0zs9qnzhbpx9dqd-python3.7-quandl-3.5.0/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (3.5.0)
Requirement already satisfied: yfinance in /nix/store/nhfcmgqz9j4mx2i4my2rg56p8yfb5qxw-python3.7-yfinance-0.1.55/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (0.1.55)
Requirement already satisfied: scikit-learn>=0.20.0 in /nix/store/qb3wcq89jdkbbr2hbfkkj2hmfrr5jyjc-python3.7-scikit-learn-0.23.2/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (0.23.2)
Requirement already satisfied: scipy>=1.4 in /nix/store/j6pbb16lzic2ia5fh5ifi9zhz31g93ix-python3.7-scipy-1.5.4/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (1.5.4)
Requirement already satisfied: setuptools>=40.1.0 in /nix/store/qd0xh9kqz3srdbr53pgl9s7xbdkiyc18-python3.7-setuptools-47.3.1/lib/python3.7/site-packages (from qiskit-aqua==0.7.5) (47.3.1.post0)
Requirement already satisfied: ply>=3.10 in /nix/store/dsa17jz0w7k71vyh8l2srjj9rpcvdwr6-python3.7-ply-3.11/lib/python3.7/site-packages (from qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (3.11)
Requirement already satisfied: dill>=0.3 in /nix/store/311apkllr7wzsv83zpyf3kzzjiykmvi5-python3.7-dill-0.3.1.1/lib/python3.7/site-packages (from qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (0.3.1.1)
Requirement already satisfied: python-constraint>=1.4 in /nix/store/6pqfcp76xfcda7kxyd5kl67dlqzkgxpb-python3.7-python-constraint-1.4.0/lib/python3.7/site-packages (from qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (1.4.0)
Requirement already satisfied: retworkx>=0.4.0 in /nix/store/9hk6b5n162yqwvg7ayrs8g5kyzwsqyiq-retworkx-0.4.0/lib/python3.7/site-packages (from qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (0.4.0)
Requirement already satisfied: fastjsonschema>=2.10 in /nix/store/2yd2zzf8jkdk5c20y2wki9mnl52dx75l-python3.7-fastjsonschema-2.14.4/lib/python3.7/site-packages (from qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (2.14.4)
Requirement already satisfied: python-dateutil>=2.8.0 in /nix/store/ky0dgzjxa5d03wxapb4w47g07rfnh27i-python3.7-python-dateutil-2.8.1/lib/python3.7/site-packages (from qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (2.8.1)
Requirement already satisfied: jsonschema>=2.6 in /nix/store/xqpq0dfp6z9qlba3xyc6x810qapff25p-python3.7-jsonschema-3.2.0/lib/python3.7/site-packages (from qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (3.2.0)
Requirement already satisfied: decorator>=4.3.0 in /nix/store/29p6xlsfzaphlljyj1yhx2fl9sccjkgn-python3.7-decorator-4.4.2/lib/python3.7/site-packages (from networkx>=2.2->qiskit-aqua==0.7.5) (4.4.2)
Requirement already satisfied: six in /nix/store/8fpdmdk0sm5alpigxmf0smig0ca6bljk-python3.7-six-1.15.0/lib/python3.7/site-packages (from docplex->qiskit-aqua==0.7.5) (1.15.0)
Requirement already satisfied: requests in /nix/store/7gv5qcqg19803hm9sjhc3nh7z8m22g8a-python3.7-requests-2.25.0/lib/python3.7/site-packages (from docplex->qiskit-aqua==0.7.5) (2.25.0)
Requirement already satisfied: mpmath>=0.19 in /nix/store/fdg7a464n81r0adjjvkisvhj68c5mljp-python3.7-mpmath-1.1.0/lib/python3.7/site-packages (from sympy>=1.3->qiskit-aqua==0.7.5) (1.1.0)
Requirement already satisfied: pytz>=2017.2 in /nix/store/jkpm45rzjaf7y233292q9wrkdw4p8jkf-python3.7-pytz-2020.1/lib/python3.7/site-packages (from pandas->qiskit-aqua==0.7.5) (2020.1)
Requirement already satisfied: more-itertools in /nix/store/4dn2jlclgpzswziz5h93c2f3vm118bi1-python3.7-more-itertools-8.4.0/lib/python3.7/site-packages (from quandl->qiskit-aqua==0.7.5) (8.4.0)
Requirement already satisfied: inflection>=0.3.1 in /nix/store/8dmvs225dlqbhkpk6xxm5xanjy526sv2-python3.7-inflection-0.5.1/lib/python3.7/site-packages (from quandl->qiskit-aqua==0.7.5) (0.5.1)
Requirement already satisfied: multitasking>=0.0.7 in /nix/store/gq2ind1cx5974cgrxl75vwxq3a604rix-python3.7-multitasking-0.0.9/lib/python3.7/site-packages (from yfinance->qiskit-aqua==0.7.5) (0.0.9)
Requirement already satisfied: lxml>=4.5.1 in /nix/store/nmimmf48gjrwa5cggdrg744kry09d528-python3.7-lxml-4.5.2/lib/python3.7/site-packages (from yfinance->qiskit-aqua==0.7.5) (4.5.2)
Requirement already satisfied: joblib>=0.11 in /nix/store/y9akmhyyi0glzlil8mgs064rkf3lybn5-python3.7-joblib-0.16.0/lib/python3.7/site-packages (from scikit-learn>=0.20.0->qiskit-aqua==0.7.5) (0.16.0)
Requirement already satisfied: threadpoolctl>=2.0.0 in /nix/store/1b3fsds8fbsbxvk0k5ka9xpbm2sjfyxr-python3.7-threadpoolctl-2.1.0/lib/python3.7/site-packages (from scikit-learn>=0.20.0->qiskit-aqua==0.7.5) (2.1.0)
Requirement already satisfied: pyrsistent>=0.14.0 in /nix/store/1jqx6ryr2chw7x5mc5j3lzk3axdzx2y1-python3.7-pyrsistent-0.16.1/lib/python3.7/site-packages (from jsonschema>=2.6->qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (0.16.1)
Requirement already satisfied: importlib-metadata; python_version < "3.8" in /nix/store/bmri5122kcqikag510ds6apz9rrh7z9z-python3.7-importlib-metadata-1.7.0/lib/python3.7/site-packages (from jsonschema>=2.6->qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (1.7.0)
Requirement already satisfied: attrs>=17.4.0 in /nix/store/bqis3x14zi2kv7p8hbr8y9isl6fxmkcx-python3.7-attrs-19.3.0/lib/python3.7/site-packages (from jsonschema>=2.6->qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (19.3.0)
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/5v712328i0kpqyickgbzwz2ivkx9pv70-python3.7-certifi-2020.6.20/lib/python3.7/site-packages (from requests->docplex->qiskit-aqua==0.7.5) (2020.6.20)
Requirement already satisfied: idna<3,>=2.5 in /nix/store/a5hz9sl35z72a7g4iv1ky6klqvg7hd35-python3.7-idna-2.10/lib/python3.7/site-packages (from requests->docplex->qiskit-aqua==0.7.5) (2.10)
Requirement already satisfied: urllib3<1.27,>=1.21.1 in /nix/store/8x3bqn2vz3yc2cjbnccpv69bhk4v5lig-python3.7-urllib3-1.25.11/lib/python3.7/site-packages (from requests->docplex->qiskit-aqua==0.7.5) (1.25.11)
Requirement already satisfied: chardet<4,>=3.0.2 in /nix/store/7sd7jl9qpdqjz4jhnv6azlp2gyfvhvmx-python3.7-chardet-3.0.4/lib/python3.7/site-packages (from requests->docplex->qiskit-aqua==0.7.5) (3.0.4)
Requirement already satisfied: zipp>=0.5 in /nix/store/x9wpinsysc2ik2fwikk19mdhvfaidmsv-python3.7-zipp-3.1.0/lib/python3.7/site-packages (from importlib-metadata; python_version < "3.8"->jsonschema>=2.6->qiskit-terra>=0.15.0->qiskit-aqua==0.7.5) (3.1.0)
Installing collected packages: qiskit-aqua
Successfully installed qiskit-aqua-0.7.5
/build/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ik1a7k8440nav4nldp0236am963s786w-python3.7-qiskit-aqua-0.7.5
shrinking /nix/store/ik1a7k8440nav4nldp0236am963s786w-python3.7-qiskit-aqua-0.7.5/lib/python3.7/site-packages/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/ik1a7k8440nav4nldp0236am963s786w-python3.7-qiskit-aqua-0.7.5/lib/python3.7/site-packages/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/ik1a7k8440nav4nldp0236am963s786w-python3.7-qiskit-aqua-0.7.5/lib/python3.7/site-packages/qiskit/chemistry/drivers/gaussiand/gauopen/qcmatrixio.cpython-37m-x86_64-linux-gnu.so
strip is /nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ik1a7k8440nav4nldp0236am963s786w-python3.7-qiskit-aqua-0.7.5/lib 
patching script interpreter paths in /nix/store/ik1a7k8440nav4nldp0236am963s786w-python3.7-qiskit-aqua-0.7.5
checking for references to /build/ in /nix/store/ik1a7k8440nav4nldp0236am963s786w-python3.7-qiskit-aqua-0.7.5...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qiskit.aqua qiskit.aqua.algorithms qiskit.chemistry qiskit.finance qiskit.ml qiskit.optimization
Matplotlib created a temporary config/cache directory at /build/matplotlib-uqg8lt2t because the default path (/homeless-shelter/.config/matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
/nix/store/51zfy36ihw8jxgxql3nch2hrldp1lamw-python3.7-qiskit-terra-0.15.1/lib/python3.7/site-packages/qiskit/__init__.py:76: RuntimeWarning: Could not import the IBMQ provider from the qiskit-ibmq-provider package. Install qiskit-ibmq-provider or check your installation.
  RuntimeWarning)
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.7.9, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
rootdir: /build/source
[1mcollecting ... [0m[1m
collecting 0 items                                                             [0m[1m
collecting 1103 items                                                          [0m[1m
collecting 1414 items                                                          [0m[1m
collected 1558 items / 153 deselected / 1405 selected                          [0m

test/aqua/test_amplitude_estimation.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [  2%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                                [  2%][0m
test/aqua/test_bernstein_vazirani.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m    [  5%][0m
test/aqua/test_custom_circuit_oracle.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                             [  5%][0m
test/aqua/test_deutsch_jozsa.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [  8%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                 [ 10%][0m
test/aqua/test_entangler_map.py [32m.[0m[32m.[0m[33m                                       [ 10%][0m
test/aqua/test_fixed_value_comparator.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                      [ 10%][0m
test/aqua/test_grover.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 14%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 19%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 24%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 29%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 34%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 39%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 45%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 50%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                [ 51%][0m
test/aqua/test_initial_state_custom.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                    [ 52%][0m
test/aqua/test_initial_state_zero.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                [ 53%][0m
test/aqua/test_iqpe.py [32m.[0m[32m.[0m[32m.[0m[33m                                               [ 53%][0m
test/aqua/test_logging.py [32m.[0m[33m                                              [ 53%][0m
test/aqua/test_logical_expression_oracle.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 55%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                             [ 57%][0m
test/aqua/test_measure_error_mitigation.py [32m.[0m[32m.[0m[32m.[0m[33m                           [ 57%][0m
test/aqua/test_nlopt_optimizers.py [33ms[0m[33ms[0m[33ms[0m[33m                                   [ 57%][0m
test/aqua/test_numpy_eigen_solver.py [32m.[0m[32m.[0m[32m.[0m[33m                                 [ 58%][0m
test/aqua/test_numpy_ls_solver.py [32m.[0m[33m                                      [ 58%][0m
test/aqua/test_numpy_minimum_eigen_solver.py [32m.[0m[32m.[0m[32m.[0m[33m                         [ 58%][0m
test/aqua/test_optimizer_aqqd.py [32m.[0m[33m                                       [ 58%][0m
test/aqua/test_optimizers.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[33m                                 [ 59%][0m
test/aqua/test_qpe.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                               [ 59%][0m
test/aqua/test_rmg.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                             [ 60%][0m
test/aqua/test_shor.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                        [ 60%][0m
test/aqua/test_simon.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 64%]
[0m[33m                                                                         [ 64%][0m
test/aqua/test_skip_qobj_validation.py [32m.[0m[32m.[0m[32m.[0m[33m                               [ 64%][0m
test/aqua/test_sklearn_svm.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                       [ 64%][0m
test/aqua/test_subsystem.py [32m.[0m[32m.[0m[33m                                           [ 64%][0m
test/aqua/test_weighted_sum_operator.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                       [ 65%][0m
test/aqua/operators/test_abelian_grouper.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                      [ 65%][0m
test/aqua/operators/test_aer_pauli_expectation.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                [ 66%][0m
test/aqua/operators/test_evolution.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                         [ 67%][0m
test/aqua/operators/test_matrix_expectation.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                    [ 67%][0m
test/aqua/operators/test_op_construction.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m    [ 69%][0m
test/aqua/operators/test_pauli_basis_change.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                      [ 69%][0m
test/aqua/operators/test_pauli_expectation.py [32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                  [ 70%][0m
test/aqua/operators/test_state_construction.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m              [ 71%][0m
test/aqua/operators/test_state_op_meas_evals.py [32m.[0m[32m.[0m[32m.[0m[33m                      [ 71%][0m
test/aqua/operators/legacy/test_matrix_operator.py [32m.[0m[32m.[0m[33m                    [ 71%][0m
test/aqua/operators/legacy/test_op_converter.py [32m.[0m[32m.[0m[33m                       [ 71%][0m
test/aqua/operators/legacy/test_tpb_grouped_weighted_pauli_operator.py [32m.[0m[33m [ 71%]
[0m[32m.[0m[32m.[0m[33m                                                                       [ 71%][0m
test/aqua/operators/legacy/test_weighted_pauli_operator.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 72%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                                 [ 73%][0m
test/chemistry/test_app_mgse.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                                    [ 73%][0m
test/chemistry/test_bksf_mapping.py [32m.[0m[32m.[0m[33m                                   [ 73%][0m
test/chemistry/test_core_hamiltonian.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                         [ 74%][0m
test/chemistry/test_core_hamiltonian_orb_reduce.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                [ 74%][0m
test/chemistry/test_core_hamiltonian_symmetries.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m             [ 75%][0m
test/chemistry/test_driver_fcidump.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m        [ 77%][0m
test/chemistry/test_driver_fcidump_dumper.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                    [ 78%][0m
test/chemistry/test_driver_gaussian.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                   [ 79%][0m
test/chemistry/test_driver_gaussian_extra.py [32m.[0m[33m                           [ 79%][0m
test/chemistry/test_driver_gaussian_from_mat.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m          [ 80%][0m
test/chemistry/test_driver_hdf5.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                       [ 81%][0m
test/chemistry/test_driver_hdf5_save.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                  [ 82%][0m
test/chemistry/test_driver_methods_fcidump.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                      [ 82%][0m
test/chemistry/test_driver_methods_gaussian.py [33ms[0m[33ms[0m[33ms[0m[33m                       [ 82%][0m
test/chemistry/test_driver_methods_psi4.py [33ms[0m[33ms[0m[33ms[0m[33m                           [ 83%][0m
test/chemistry/test_driver_methods_pyquante.py [33ms[0m[33ms[0m[33ms[0m[33m                       [ 83%][0m
test/chemistry/test_driver_methods_pyscf.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                       [ 83%][0m
test/chemistry/test_driver_psi4.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                       [ 84%][0m
test/chemistry/test_driver_psi4_extra.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                            [ 85%][0m
test/chemistry/test_driver_pyquante.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                   [ 86%][0m
test/chemistry/test_driver_pyscf.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                      [ 87%][0m
test/chemistry/test_driver_pyscf_extra.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                          [ 87%][0m
test/chemistry/test_end2end_with_iqpe.py [33ms[0m[33ms[0m[33ms[0m[33m                             [ 87%][0m
test/chemistry/test_end2end_with_qpe.py [33ms[0m[33ms[0m[33ms[0m[33m                              [ 88%][0m
test/chemistry/test_fermionic_operator.py [33ms[0m[33ms[0m[33ms[0m[33m                            [ 88%][0m
test/chemistry/test_initial_state_hartree_fock.py [33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m             [ 88%][0m
test/chemistry/test_logging.py [33ms[0m[33m                                         [ 89%][0m
test/chemistry/test_mp2info.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                                   [ 89%][0m
test/chemistry/test_particle_hole.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                          [ 90%][0m
test/chemistry/test_symmetries.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                                  [ 90%][0m
test/chemistry/test_uccsd_advanced.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                              [ 90%][0m
test/chemistry/test_uccsd_hartree_fock.py [32m.[0m[33m                              [ 91%][0m
test/finance/test_data_providers.py [33ms[0m[32m.[0m[32m.[0m[32m.[0m[33m                                 [ 91%][0m
test/finance/test_portfolio.py [32m.[0m[32m.[0m[33m                                        [ 91%][0m
test/finance/test_portfolio_diversification.py [33ms[0m[32m.[0m[32m.[0m[33m                       [ 91%][0m
test/ml/test_breast_cancer.py [32m.[0m[33m                                          [ 91%][0m
test/ml/test_digits.py [32m.[0m[33m                                                 [ 91%][0m
test/ml/test_gaussian.py [32m.[0m[33m                                               [ 91%][0m
test/ml/test_iris.py [32m.[0m[33m                                                   [ 91%][0m
test/ml/test_wine.py [32m.[0m[33m                                                   [ 92%][0m
test/optimization/test_admm.py [31mF[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[32m.[0m[31mF[0m[31mF[0m[31m                                 [ 92%][0m
test/optimization/test_classical_cplex.py [33ms[0m[31m                              [ 92%][0m
test/optimization/test_clique.py [32m.[0m[31m                                       [ 92%][0m
test/optimization/test_cobyla_optimizer.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                          [ 93%][0m
test/optimization/test_converters.py [32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m            [ 94%][0m
test/optimization/test_cplex_optimizer.py [33ms[0m[33ms[0m[33ms[0m[31m                            [ 95%][0m
test/optimization/test_docplex.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                [ 95%][0m
test/optimization/test_exact_cover.py [32m.[0m[31m                                  [ 95%][0m
test/optimization/test_graph_partition.py [32m.[0m[31m                              [ 95%][0m
test/optimization/test_grover_optimizer.py [31mF[0m[31mF[0m[31mF[0m[31m                           [ 95%][0m
test/optimization/test_knapsack.py [32m.[0m[32m.[0m[32m.[0m[31m                                   [ 96%][0m
test/optimization/test_linear_constraint.py [32m.[0m[31m                            [ 96%][0m
test/optimization/test_linear_expression.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                        [ 96%][0m
test/optimization/test_min_eigen_optimizer.py [33ms[0m[33ms[0m[33ms[0m[31m                        [ 96%][0m
test/optimization/test_partition.py [32m.[0m[31m                                    [ 96%][0m
test/optimization/test_qaoa.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                  [ 97%][0m
test/optimization/test_quadratic_constraint.py [32m.[0m[31m                         [ 97%][0m
test/optimization/test_quadratic_expression.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                    [ 97%][0m
test/optimization/test_quadratic_objective.py [32m.[0m[32m.[0m[31m                         [ 98%][0m
test/optimization/test_quadratic_program.py [32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[31m                  [ 98%][0m
test/optimization/test_recursive_optimization.py [33ms[0m[31m                       [ 98%][0m
test/optimization/test_set_packing.py [32m.[0m[31m                                  [ 98%][0m
test/optimization/test_slsqp.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                 [ 99%][0m
test/optimization/test_stable_set.py [32m.[0m[31m                                   [ 99%][0m
test/optimization/test_tsp.py [32m.[0m[31m                                          [ 99%][0m
test/optimization/test_variable.py [32m.[0m[32m.[0m[31m                                    [ 99%][0m
test/optimization/test_vehicle_routing.py [32m.[0m[32m.[0m[31m                             [ 99%][0m
test/optimization/test_vertex_cover.py [32m.[0m[31m                                 [100%][0m

=================================== FAILURES ===================================
[31m[1m_______________________ TestADMMOptimizer.test_admm_ex4 ________________________[0m

self = <test.optimization.test_admm.TestADMMOptimizer testMethod=test_admm_ex4>

    [94mdef[39;49;00m [92mtest_admm_ex4[39;49;00m([96mself[39;49;00m):
        [33m"""Example 4 as a unit test. Example 4 is reported in:[39;49;00m
    [33m    Gambella, C., & Simonetto, A. (2020).[39;49;00m
    [33m    Multi-block ADMM Heuristics for Mixed-Binary Optimization on Classical[39;49;00m
    [33m    and Quantum Computers.[39;49;00m
    [33m    arXiv preprint arXiv:2001.02069."""[39;49;00m
        mdl = Model([33m'[39;49;00m[33mex4[39;49;00m[33m'[39;49;00m)
    
        v = mdl.binary_var(name=[33m'[39;49;00m[33mv[39;49;00m[33m'[39;49;00m)
        w = mdl.binary_var(name=[33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m)
        [90m# pylint:disable=invalid-name[39;49;00m
        t = mdl.binary_var(name=[33m'[39;49;00m[33mt[39;49;00m[33m'[39;49;00m)
    
        b = [94m2[39;49;00m
    
        mdl.minimize(v + w + t)
        mdl.add_constraint([94m2[39;49;00m * v + [94m10[39;49;00m * w + t <= [94m3[39;49;00m, [33m"[39;49;00m[33mcons1[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(v + w + t >= b, [33m"[39;49;00m[33mcons2[39;49;00m[33m"[39;49;00m)
    
        op = QuadraticProgram()
>       op.from_docplex(mdl)

[1m[31mtest/optimization/test_admm.py[0m:72: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: ex4

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff51dec110>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m___________ TestADMMOptimizer.test_admm_ex4_no_bin_var_in_objective ____________[0m

self = <test.optimization.test_admm.TestADMMOptimizer testMethod=test_admm_ex4_no_bin_var_in_objective>

    [94mdef[39;49;00m [92mtest_admm_ex4_no_bin_var_in_objective[39;49;00m([96mself[39;49;00m):
        [33m"""Modified Example 4 as a unit test. See the description of the previous test.[39;49;00m
    [33m    This test differs from the previous in the objective: one binary variable[39;49;00m
    [33m    is omitted in objective to test a problem when a binary variable defined but is used only[39;49;00m
    [33m    in constraints.[39;49;00m
    [33m    """[39;49;00m
        mdl = Model([33m'[39;49;00m[33mex4[39;49;00m[33m'[39;49;00m)
    
        v = mdl.binary_var(name=[33m'[39;49;00m[33mv[39;49;00m[33m'[39;49;00m)
        w = mdl.binary_var(name=[33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m)
        [90m# pylint:disable=invalid-name[39;49;00m
        t = mdl.binary_var(name=[33m'[39;49;00m[33mt[39;49;00m[33m'[39;49;00m)
    
        b = [94m2[39;49;00m
    
        mdl.minimize(v + t)
        mdl.add_constraint([94m2[39;49;00m * v + [94m10[39;49;00m * w + t <= [94m3[39;49;00m, [33m"[39;49;00m[33mcons1[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(v + w + t >= b, [33m"[39;49;00m[33mcons2[39;49;00m[33m"[39;49;00m)
    
        op = QuadraticProgram()
>       op.from_docplex(mdl)

[1m[31mtest/optimization/test_admm.py[0m:110: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: ex4

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff5218a510>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m_______________________ TestADMMOptimizer.test_admm_ex5 ________________________[0m

self = <test.optimization.test_admm.TestADMMOptimizer testMethod=test_admm_ex5>

    [94mdef[39;49;00m [92mtest_admm_ex5[39;49;00m([96mself[39;49;00m):
        [33m"""Example 5 as a unit test. Example 5 is reported in:[39;49;00m
    [33m    Gambella, C., & Simonetto, A. (2020).[39;49;00m
    [33m    Multi-block ADMM Heuristics for Mixed-Binary Optimization on Classical[39;49;00m
    [33m    and Quantum Computers.[39;49;00m
    [33m    arXiv preprint arXiv:2001.02069."""[39;49;00m
        mdl = Model([33m'[39;49;00m[33mex5[39;49;00m[33m'[39;49;00m)
    
        [90m# pylint:disable=invalid-name[39;49;00m
        v = mdl.binary_var(name=[33m'[39;49;00m[33mv[39;49;00m[33m'[39;49;00m)
        w = mdl.binary_var(name=[33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m)
        t = mdl.binary_var(name=[33m'[39;49;00m[33mt[39;49;00m[33m'[39;49;00m)
    
        mdl.minimize(v + w + t)
        mdl.add_constraint([94m2[39;49;00m * v + [94m2[39;49;00m * w + t <= [94m3[39;49;00m, [33m"[39;49;00m[33mcons1[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(v + w + t >= [94m1[39;49;00m, [33m"[39;49;00m[33mcons2[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(v + w == [94m1[39;49;00m, [33m"[39;49;00m[33mcons3[39;49;00m[33m"[39;49;00m)
    
        op = QuadraticProgram()
>       op.from_docplex(mdl)

[1m[31mtest/optimization/test_admm.py[0m:147: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: ex5

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff43249710>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m_______________________ TestADMMOptimizer.test_admm_ex6 ________________________[0m

self = <test.optimization.test_admm.TestADMMOptimizer testMethod=test_admm_ex6>

    [94mdef[39;49;00m [92mtest_admm_ex6[39;49;00m([96mself[39;49;00m):
        [33m"""Example 6 as a unit test. Example 6 is reported in:[39;49;00m
    [33m    Gambella, C., & Simonetto, A. (2020).[39;49;00m
    [33m    Multi-block ADMM Heuristics for Mixed-Binary Optimization on Classical[39;49;00m
    [33m    and Quantum Computers.[39;49;00m
    [33m    arXiv preprint arXiv:2001.02069."""[39;49;00m
        mdl = Model([33m'[39;49;00m[33mex6[39;49;00m[33m'[39;49;00m)
    
        [90m# pylint:disable=invalid-name[39;49;00m
        v = mdl.binary_var(name=[33m'[39;49;00m[33mv[39;49;00m[33m'[39;49;00m)
        w = mdl.binary_var(name=[33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m)
        t = mdl.binary_var(name=[33m'[39;49;00m[33mt[39;49;00m[33m'[39;49;00m)
        u = mdl.continuous_var(name=[33m'[39;49;00m[33mu[39;49;00m[33m'[39;49;00m)
    
        mdl.minimize(v + w + t + [94m5[39;49;00m * (u - [94m2[39;49;00m) ** [94m2[39;49;00m)
        mdl.add_constraint(v + [94m2[39;49;00m * w + t + u <= [94m3[39;49;00m, [33m"[39;49;00m[33mcons1[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(v + w + t >= [94m1[39;49;00m, [33m"[39;49;00m[33mcons2[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(v + w == [94m1[39;49;00m, [33m"[39;49;00m[33mcons3[39;49;00m[33m"[39;49;00m)
    
        op = QuadraticProgram()
>       op.from_docplex(mdl)

[1m[31mtest/optimization/test_admm.py[0m:186: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: ex6

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff51584510>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m_____________________ TestADMMOptimizer.test_admm_ex6_max ______________________[0m

self = <test.optimization.test_admm.TestADMMOptimizer testMethod=test_admm_ex6_max>

    [94mdef[39;49;00m [92mtest_admm_ex6_max[39;49;00m([96mself[39;49;00m):
        [33m"""Example 6 as maximization"""[39;49;00m
        mdl = Model([33m'[39;49;00m[33mex6-max[39;49;00m[33m'[39;49;00m)
    
        [90m# pylint:disable=invalid-name[39;49;00m
        v = mdl.binary_var(name=[33m'[39;49;00m[33mv[39;49;00m[33m'[39;49;00m)
        w = mdl.binary_var(name=[33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m)
        t = mdl.binary_var(name=[33m'[39;49;00m[33mt[39;49;00m[33m'[39;49;00m)
        u = mdl.continuous_var(name=[33m'[39;49;00m[33mu[39;49;00m[33m'[39;49;00m)
    
        [90m# mdl.minimize(v + w + t + 5 * (u - 2) ** 2)[39;49;00m
        mdl.maximize(- v - w - t - [94m5[39;49;00m * (u - [94m2[39;49;00m) ** [94m2[39;49;00m)
        mdl.add_constraint(v + [94m2[39;49;00m * w + t + u <= [94m3[39;49;00m, [33m"[39;49;00m[33mcons1[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(v + w + t >= [94m1[39;49;00m, [33m"[39;49;00m[33mcons2[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(v + w == [94m1[39;49;00m, [33m"[39;49;00m[33mcons3[39;49;00m[33m"[39;49;00m)
    
        op = QuadraticProgram()
>       op.from_docplex(mdl)

[1m[31mtest/optimization/test_admm.py[0m:222: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: ex6-max

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff5150c990>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m___________________ TestADMMOptimizer.test_admm_maximization ___________________[0m

self = <test.optimization.test_admm.TestADMMOptimizer testMethod=test_admm_maximization>

    [94mdef[39;49;00m [92mtest_admm_maximization[39;49;00m([96mself[39;49;00m):
        [33m"""Tests a simple maximization problem using ADMM optimizer"""[39;49;00m
        mdl = Model([33m'[39;49;00m[33msimple-max[39;49;00m[33m'[39;49;00m)
        c = mdl.continuous_var(lb=[94m0[39;49;00m, ub=[94m10[39;49;00m, name=[33m'[39;49;00m[33mc[39;49;00m[33m'[39;49;00m)
        x = mdl.binary_var(name=[33m'[39;49;00m[33mx[39;49;00m[33m'[39;49;00m)
        mdl.maximize(c + x * x)
        op = QuadraticProgram()
>       op.from_docplex(mdl)

[1m[31mtest/optimization/test_admm.py[0m:36: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: simple-max

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff520f0210>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'ContinuousVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m____ TestADMMOptimizer.test_equality_constraints_with_continuous_variables _____[0m

self = <test.optimization.test_admm.TestADMMOptimizer testMethod=test_equality_constraints_with_continuous_variables>

    [94mdef[39;49;00m [92mtest_equality_constraints_with_continuous_variables[39;49;00m([96mself[39;49;00m):
        [33m"""Simple example to test equality constraints with continuous variables."""[39;49;00m
        mdl = Model([33m"[39;49;00m[33meq-constraints-cts-vars[39;49;00m[33m"[39;49;00m)
    
        [90m# pylint:disable=invalid-name[39;49;00m
        v = mdl.binary_var(name=[33m'[39;49;00m[33mv[39;49;00m[33m'[39;49;00m)
        w = mdl.continuous_var(name=[33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m, lb=[94m0.[39;49;00m)
        t = mdl.continuous_var(name=[33m'[39;49;00m[33mt[39;49;00m[33m'[39;49;00m, lb=[94m0.[39;49;00m)
    
        mdl.minimize(v + w + t)
        mdl.add_constraint([94m2[39;49;00m * v + w >= [94m2[39;49;00m, [33m"[39;49;00m[33mcons1[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(w + t == [94m1[39;49;00m, [33m"[39;49;00m[33mcons2[39;49;00m[33m"[39;49;00m)
    
        op = QuadraticProgram()
>       op.from_docplex(mdl)

[1m[31mtest/optimization/test_admm.py[0m:255: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: eq-constraints-cts-vars

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff5219c9d0>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m___________________ TestADMMOptimizer.test_quad_constraints ____________________[0m

self = <test.optimization.test_admm.TestADMMOptimizer testMethod=test_quad_constraints>

    [94mdef[39;49;00m [92mtest_quad_constraints[39;49;00m([96mself[39;49;00m):
        [33m"""Simple example to test quadratic constraints."""[39;49;00m
        mdl = Model([33m'[39;49;00m[33mquad-constraints[39;49;00m[33m'[39;49;00m)
    
        v = mdl.binary_var(name=[33m'[39;49;00m[33mv[39;49;00m[33m'[39;49;00m)
        w = mdl.continuous_var(name=[33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m, lb=[94m0.[39;49;00m)
    
        mdl.minimize(v + w)
        mdl.add_constraint(v + w >= [94m1[39;49;00m, [33m"[39;49;00m[33mcons2[39;49;00m[33m"[39;49;00m)
        mdl.add_constraint(v ** [94m2[39;49;00m + w ** [94m2[39;49;00m <= [94m1[39;49;00m, [33m"[39;49;00m[33mcons2[39;49;00m[33m"[39;49;00m)
    
        op = QuadraticProgram()
>       op.from_docplex(mdl)

[1m[31mtest/optimization/test_admm.py[0m:286: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: quad-constraints

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff515aecd0>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m________________ TestConverters.test_continuous_variable_decode ________________[0m

self = <test.optimization.test_converters.TestConverters testMethod=test_continuous_variable_decode>

    [94mdef[39;49;00m [92mtest_continuous_variable_decode[39;49;00m([96mself[39;49;00m):
        [33m""" Test decode func of IntegerToBinaryConverter for continuous variables"""[39;49;00m
        [94mtry[39;49;00m:
            mdl = Model([33m'[39;49;00m[33mtest_continuous_varable_decode[39;49;00m[33m'[39;49;00m)
            c = mdl.continuous_var(lb=[94m0[39;49;00m, ub=[94m10.9[39;49;00m, name=[33m'[39;49;00m[33mc[39;49;00m[33m'[39;49;00m)
            x = mdl.binary_var(name=[33m'[39;49;00m[33mx[39;49;00m[33m'[39;49;00m)
            mdl.maximize(c + x * x)
            op = QuadraticProgram()
>           op.from_docplex(mdl)

[1m[31mtest/optimization/test_converters.py[0m:477: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: test_continuous_varable_decode

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff520c8d90>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'ContinuousVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m_________________ TestGroverOptimizer.test_qubo_gas_int_simple _________________[0m

self = <test.optimization.test_grover_optimizer.TestGroverOptimizer testMethod=test_qubo_gas_int_simple>

    [94mdef[39;49;00m [92mtest_qubo_gas_int_simple[39;49;00m([96mself[39;49;00m):
        [33m"""Test for simple case, with 2 linear coeffs and no quadratic coeffs or constants."""[39;49;00m
    
        [90m# Input.[39;49;00m
        model = Model()
        x_0 = model.binary_var(name=[33m'[39;49;00m[33mx0[39;49;00m[33m'[39;49;00m)
        x_1 = model.binary_var(name=[33m'[39;49;00m[33mx1[39;49;00m[33m'[39;49;00m)
        model.minimize(-x_0+[94m2[39;49;00m*x_1)
        op = QuadraticProgram()
>       op.from_docplex(model)

[1m[31mtest/optimization/test_grover_optimizer.py[0m:73: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: docplex_model2

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff52173910>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m____________ TestGroverOptimizer.test_qubo_gas_int_simple_maximize _____________[0m

self = <test.optimization.test_grover_optimizer.TestGroverOptimizer testMethod=test_qubo_gas_int_simple_maximize>

    [94mdef[39;49;00m [92mtest_qubo_gas_int_simple_maximize[39;49;00m([96mself[39;49;00m):
        [33m"""Test for simple case, but with maximization."""[39;49;00m
    
        [90m# Input.[39;49;00m
        model = Model()
        x_0 = model.binary_var(name=[33m'[39;49;00m[33mx0[39;49;00m[33m'[39;49;00m)
        x_1 = model.binary_var(name=[33m'[39;49;00m[33mx1[39;49;00m[33m'[39;49;00m)
        model.maximize(-x_0+[94m2[39;49;00m*x_1)
        op = QuadraticProgram()
>       op.from_docplex(model)

[1m[31mtest/optimization/test_grover_optimizer.py[0m:90: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: docplex_model3

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff43726ed0>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m__________________ TestGroverOptimizer.test_qubo_gas_int_zero __________________[0m

self = <test.optimization.test_grover_optimizer.TestGroverOptimizer testMethod=test_qubo_gas_int_zero>

    [94mdef[39;49;00m [92mtest_qubo_gas_int_zero[39;49;00m([96mself[39;49;00m):
        [33m"""Test for when the answer is zero."""[39;49;00m
    
        [90m# Input.[39;49;00m
        model = Model()
        x_0 = model.binary_var(name=[33m'[39;49;00m[33mx0[39;49;00m[33m'[39;49;00m)
        x_1 = model.binary_var(name=[33m'[39;49;00m[33mx1[39;49;00m[33m'[39;49;00m)
        model.minimize([94m0[39;49;00m*x_0+[94m0[39;49;00m*x_1)
        op = QuadraticProgram()
>       op.from_docplex(model)

[1m[31mtest/optimization/test_grover_optimizer.py[0m:56: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: docplex_model4

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff50e46410>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[31m[1m______________________ TestQuadraticProgram.test_docplex _______________________[0m

self = <test.optimization.test_quadratic_program.TestQuadraticProgram testMethod=test_docplex>

    [94mdef[39;49;00m [92mtest_docplex[39;49;00m([96mself[39;49;00m):
        [33m"""test from_docplex and to_docplex"""[39;49;00m
        q_p = QuadraticProgram([33m'[39;49;00m[33mtest[39;49;00m[33m'[39;49;00m)
        q_p.binary_var(name=[33m'[39;49;00m[33mx[39;49;00m[33m'[39;49;00m)
        q_p.integer_var(name=[33m'[39;49;00m[33my[39;49;00m[33m'[39;49;00m, lowerbound=-[94m2[39;49;00m, upperbound=[94m4[39;49;00m)
        q_p.continuous_var(name=[33m'[39;49;00m[33mz[39;49;00m[33m'[39;49;00m, lowerbound=-[94m1.5[39;49;00m, upperbound=[94m3.2[39;49;00m)
        q_p.minimize(constant=[94m1[39;49;00m, linear={[33m'[39;49;00m[33mx[39;49;00m[33m'[39;49;00m: [94m1[39;49;00m, [33m'[39;49;00m[33my[39;49;00m[33m'[39;49;00m: [94m2[39;49;00m},
                     quadratic={([33m'[39;49;00m[33mx[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33my[39;49;00m[33m'[39;49;00m): -[94m1[39;49;00m, ([33m'[39;49;00m[33mz[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mz[39;49;00m[33m'[39;49;00m): [94m2[39;49;00m})
        q_p.linear_constraint({[33m'[39;49;00m[33mx[39;49;00m[33m'[39;49;00m: [94m2[39;49;00m, [33m'[39;49;00m[33mz[39;49;00m[33m'[39;49;00m: -[94m1[39;49;00m}, [33m'[39;49;00m[33m==[39;49;00m[33m'[39;49;00m, [94m1[39;49;00m)
        q_p.quadratic_constraint({[33m'[39;49;00m[33mx[39;49;00m[33m'[39;49;00m: [94m2[39;49;00m, [33m'[39;49;00m[33mz[39;49;00m[33m'[39;49;00m: -[94m1[39;49;00m}, {([33m'[39;49;00m[33my[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mz[39;49;00m[33m'[39;49;00m): [94m3[39;49;00m}, [33m'[39;49;00m[33m==[39;49;00m[33m'[39;49;00m, [94m1[39;49;00m)
        q_p2 = QuadraticProgram()
>       q_p2.from_docplex(q_p.to_docplex())

[1m[31mtest/optimization/test_quadratic_program.py[0m:522: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = \ This file has been generated by DOcplex
\ ENCODING=ISO-8859-1
\Problem name: test

Minimize
 obj:
Subject To

Bounds
End

model = <docplex.mp.model.Model object at 0x7fff52100f50>

    [94mdef[39;49;00m [92mfrom_docplex[39;49;00m([96mself[39;49;00m, model: Model) -> [94mNone[39;49;00m:
        [33m"""Loads this quadratic program from a docplex model.[39;49;00m
    [33m[39;49;00m
    [33m    Note that this supports only basic functions of docplex as follows:[39;49;00m
    [33m    - quadratic objective function[39;49;00m
    [33m    - linear / quadratic constraints[39;49;00m
    [33m    - binary / integer / continuous variables[39;49;00m
    [33m[39;49;00m
    [33m    Args:[39;49;00m
    [33m        model: The docplex model to be loaded.[39;49;00m
    [33m[39;49;00m
    [33m    Raises:[39;49;00m
    [33m        QiskitOptimizationError: if the model contains unsupported elements.[39;49;00m
    [33m    """[39;49;00m
    
        [90m# clear current problem[39;49;00m
        [96mself[39;49;00m.clear()
    
        [90m# get name[39;49;00m
        [96mself[39;49;00m.name = model.name
    
        [90m# get variables[39;49;00m
        [90m# keep track of names separately, since docplex allows to have None names.[39;49;00m
        var_names = {}
        [94mfor[39;49;00m x [95min[39;49;00m model.iter_variables():
>           [94mif[39;49;00m x.get_vartype().one_letter_symbol() == [33m'[39;49;00m[33mC[39;49;00m[33m'[39;49;00m:
[1m[31mE           AttributeError: 'BinaryVarType' object has no attribute 'one_letter_symbol'[0m

[1m[31mqiskit/optimization/problems/quadratic_program.py[0m:563: AttributeError
[33m=============================== warnings summary ===============================[0m
/nix/store/qc9rkdabkhxh2k0npbj40q2h91g4ff8f-python3.7-Cython-0.29.21/lib/python3.7/site-packages/pyximport/pyximport.py:51
  /nix/store/qc9rkdabkhxh2k0npbj40q2h91g4ff8f-python3.7-Cython-0.29.21/lib/python3.7/site-packages/pyximport/pyximport.py:51: DeprecationWarning: the imp module is deprecated in favour of importlib; see the module's documentation for alternative uses
    import imp

/nix/store/51zfy36ihw8jxgxql3nch2hrldp1lamw-python3.7-qiskit-terra-0.15.1/lib/python3.7/site-packages/qiskit/__init__.py:76
  /nix/store/51zfy36ihw8jxgxql3nch2hrldp1lamw-python3.7-qiskit-terra-0.15.1/lib/python3.7/site-packages/qiskit/__init__.py:76: RuntimeWarning: Could not import the IBMQ provider from the qiskit-ibmq-provider package. Install qiskit-ibmq-provider or check your installation.
    RuntimeWarning)

test/chemistry/test_driver.py:21
  /build/source/test/chemistry/test_driver.py:21: PytestCollectionWarning: cannot collect test class 'TestDriver' because it has a __init__ constructor (from: test/chemistry/test_driver.py)
    class TestDriver(ABC):

test/chemistry/test_driver.py:21
  /build/source/test/chemistry/test_driver.py:21: PytestCollectionWarning: cannot collect test class 'TestDriver' because it has a __init__ constructor (from: test/chemistry/test_driver_gaussian.py)
    class TestDriver(ABC):

test/chemistry/test_driver.py:21
  /build/source/test/chemistry/test_driver.py:21: PytestCollectionWarning: cannot collect test class 'TestDriver' because it has a __init__ constructor (from: test/chemistry/test_driver_gaussian_from_mat.py)
    class TestDriver(ABC):

test/chemistry/test_driver.py:21
  /build/source/test/chemistry/test_driver.py:21: PytestCollectionWarning: cannot collect test class 'TestDriver' because it has a __init__ constructor (from: test/chemistry/test_driver_hdf5.py)
    class TestDriver(ABC):

test/chemistry/test_driver.py:21
  /build/source/test/chemistry/test_driver.py:21: PytestCollectionWarning: cannot collect test class 'TestDriver' because it has a __init__ constructor (from: test/chemistry/test_driver_hdf5_save.py)
    class TestDriver(ABC):

test/chemistry/test_driver.py:21
  /build/source/test/chemistry/test_driver.py:21: PytestCollectionWarning: cannot collect test class 'TestDriver' because it has a __init__ constructor (from: test/chemistry/test_driver_psi4.py)
    class TestDriver(ABC):

test/chemistry/test_driver.py:21
  /build/source/test/chemistry/test_driver.py:21: PytestCollectionWarning: cannot collect test class 'TestDriver' because it has a __init__ constructor (from: test/chemistry/test_driver_pyquante.py)
    class TestDriver(ABC):

test/chemistry/test_driver.py:21
  /build/source/test/chemistry/test_driver.py:21: PytestCollectionWarning: cannot collect test class 'TestDriver' because it has a __init__ constructor (from: test/chemistry/test_driver_pyscf.py)
    class TestDriver(ABC):

test/aqua/operators/test_state_construction.py::TestStateConstruction::test_state_to_matrix
  /nix/store/8jm8fxrammv0n3fln5d0k6bs6pp4zda2-python3.7-numpy-1.19.4/lib/python3.7/site-packages/numpy/core/fromnumeric.py:87: VisibleDeprecationWarning: Creating an ndarray from ragged nested sequences (which is a list-or-tuple of lists-or-tuples-or ndarrays with different lengths or shapes) is deprecated. If you meant to do this, you must specify 'dtype=object' when creating the ndarray
    return ufunc.reduce(obj, axis, dtype, out, **passkwargs)

test/chemistry/test_driver_gaussian_from_mat.py::TestDriverGaussianFromMat::test_driver_atom_symbol
  /build/source/qiskit/chemistry/drivers/gaussiand/gauopen/QCOpMat.py:185: DeprecationWarning: invalid escape sequence \.
    if re.match("^-0\.0*$",str): str = str[1:]

test/finance/test_portfolio.py::TestPortfolio::test_portfolio
test/finance/test_portfolio.py::TestPortfolio::test_portfolio
test/finance/test_portfolio.py::TestPortfolio::test_portfolio_qaoa
test/finance/test_portfolio.py::TestPortfolio::test_portfolio_qaoa
  /nix/store/8jm8fxrammv0n3fln5d0k6bs6pp4zda2-python3.7-numpy-1.19.4/lib/python3.7/site-packages/numpy/matrixlib/defmatrix.py:69: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(data, dtype=dtype, copy=False)

test/optimization/test_converters.py::TestConverters::test_empty_problem_deprecated
test/optimization/test_converters.py::TestConverters::test_optimizationproblem_to_ising_deprecated
  /build/source/qiskit/optimization/converters/quadratic_program_converter.py:52: DeprecationWarning: The qiskit.optimization.converters.QuadraticProgramConverter.encode() method is deprecated as of 0.7.4 and will be removed no sooner than 3 months after the release. You should use qiskit.optimization.converters.QuadraticProgramConverter.convert() instead.
    DeprecationWarning, stacklevel=1)

test/optimization/test_converters.py::TestConverters::test_empty_problem_deprecated
test/optimization/test_converters.py::TestConverters::test_optimizationproblem_to_ising_deprecated
test/optimization/test_converters.py::TestConverters::test_valid_variable_type_deprecated
  /build/source/qiskit/optimization/converters/quadratic_program_to_ising.py:33: DeprecationWarning: The QuadraticProgramToIsing class is deprecated and will be removed in a future release. Use the .to_ising() method on a QuadraticProgram object instead.
    "instead.", DeprecationWarning)

test/optimization/test_converters.py::TestConverters::test_ising_to_quadraticprogram_linear_deprecated
test/optimization/test_converters.py::TestConverters::test_ising_to_quadraticprogram_quadratic_deprecated
  /build/source/qiskit/optimization/converters/ising_to_quadratic_program.py:47: DeprecationWarning: The IsingToQuadraticProgram class is deprecated and will be removed in a future release. Use the .from_ising() method on the QuadraticProgram class instead.
    "instead.", DeprecationWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========================== short test summary info ============================
FAILED test/optimization/test_admm.py::TestADMMOptimizer::test_admm_ex4 - Att...
FAILED test/optimization/test_admm.py::TestADMMOptimizer::test_admm_ex4_no_bin_var_in_objective
FAILED test/optimization/test_admm.py::TestADMMOptimizer::test_admm_ex5 - Att...
FAILED test/optimization/test_admm.py::TestADMMOptimizer::test_admm_ex6 - Att...
FAILED test/optimization/test_admm.py::TestADMMOptimizer::test_admm_ex6_max
FAILED test/optimization/test_admm.py::TestADMMOptimizer::test_admm_maximization
FAILED test/optimization/test_admm.py::TestADMMOptimizer::test_equality_constraints_with_continuous_variables
FAILED test/optimization/test_admm.py::TestADMMOptimizer::test_quad_constraints
FAILED test/optimization/test_converters.py::TestConverters::test_continuous_variable_decode
FAILED test/optimization/test_grover_optimizer.py::TestGroverOptimizer::test_qubo_gas_int_simple
FAILED test/optimization/test_grover_optimizer.py::TestGroverOptimizer::test_qubo_gas_int_simple_maximize
FAILED test/optimization/test_grover_optimizer.py::TestGroverOptimizer::test_qubo_gas_int_zero
FAILED test/optimization/test_quadratic_program.py::TestQuadraticProgram::test_docplex
[31m= [31m[1m13 failed[0m, [32m1216 passed[0m, [33m176 skipped[0m, [33m153 deselected[0m, [33m23 warnings[0m[31m in 162.29s (0:02:42)[0m[31m =[0m
```
